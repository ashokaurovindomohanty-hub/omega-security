import { useState, useEffect } from "react"
export default function EDR() {
  const [alerts, setAlerts] = useState<any[]>([])
  return (
    <div className="p-6">
      <h1 className="text-2xl font-bold">EDR Dashboard</h1>
      <p className="text-sm opacity-70">Endpoint Detection & Response</p>
      <button onClick={()=>alert('Isolate endpoint triggered')} className="mt-4 px-4 py-2 bg-red-600 text-white rounded">Isolate Endpoint</button>
      <div className="mt-4">Alerts: {alerts.length}</div>
    </div>
  )
}
