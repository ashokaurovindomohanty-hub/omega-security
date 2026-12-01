import Stripe from "stripe";
export async function POST(req: Request){
 const stripe = new Stripe(process.env.STRIPE_SECRET_KEY!);
 const sig = req.headers.get("stripe-signature")!;
 const body = await req.text();
 try{
   const event = stripe.webhooks.constructEvent(body, sig, process.env.STRIPE_WEBHOOK_SECRET!);
   if(event.type === "checkout.session.completed"){
     console.log("Pro unlocked for:", event.data.object.customer_email);
   }
   return new Response(JSON.stringify({received:true}), {status:200});
 }catch(err:any){
   return new Response(`Webhook error: ${err.message}`, {status:400});
 }
}
