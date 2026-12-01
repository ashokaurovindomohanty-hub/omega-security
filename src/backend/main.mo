import HashMap "mo:base/HashMap";
import Text "mo:base/Text";
import Time "mo:base/Time";
import Iter "mo:base/Iter";
actor {
  public type Alert = {
    id: Text;
    endpoint: Text;
    threat: Text;
    timestamp: Int;
    status: Text;
  };
  stable var alerts : [(Text, Alert)] = [];
  var alertMap = HashMap.HashMap<Text, Alert>(10, Text.equal, Text.hash);
  public func reportThreat(endpoint: Text, threat: Text) : async Text {
    let id = endpoint # "-" # Int.toText(Time.now());
    let alert : Alert = { id; endpoint; threat; timestamp = Time.now(); status = "detected" };
    alertMap.put(id, alert);
    return id;
  };
  public func isolateEndpoint(endpoint: Text) : async Text {
    return "Endpoint " # endpoint # " isolated";
  };
  public query func getAlerts() : async [Alert] {
    return Iter.toArray(alertMap.vals());
  };
  system func preupgrade() { alerts := Iter.toArray(alertMap.entries()); };
  system func postupgrade() {
    alertMap := HashMap.HashMap<Text, Alert>(10, Text.equal, Text.hash);
    for ((k,v) in alerts.vals()) { alertMap.put(k,v); };
  };
}
