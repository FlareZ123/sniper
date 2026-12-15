// Independent truncation resultant/shape inequality (A1).
bool trunc_resultant(Trunc g){
 I p=g.pq,d=g.d,ww=g.ww;
 if(d.l<=0||d.h>=S||p.l<=0)return false;
 I B=(ww/d).sq();
 // The cubic requires s^2 < 1/3, since (1-r)(3r-1) <= 1/3.
 if(B.l>rat(1,3).h)return true;
 // Product implies p(1-d^2)<=8*d^3/27.
 I A=((p/d)/d)/d;
 // A negative cubic value at t bounds the stable first root r<t.
 // For t<=2/3, r^2(1-r) is increasing on [0,t].
 for(I t:{rat(3,8),rat(2,5),rat(17,40),rat(9,20),rat(1,2),rat(3,5)}){
  if((1+B-4*t+3*t.sq()+d*t*(1+B-t.sq())).h<0&&
     (A*(1-(d*t).sq())-2*t.sq()*(1-t)).l>0)return true;
 }
 if((A*(1-d.sq())-rat(8,27)).l>0)return true;
 // Normalized cubic resultant.  All three possible roots are covered.
 I d2=d.sq(),d3=d2*d,d4=d2.sq(),L=(1-d).sq()+B*d2;
 I k2=(B+1).sq()*d4+(16*d-30)*B*d2+((16*d-62)*d+72)*d-27;
 I k1=(4*d-24)*B.sq()*d+((8*d-32)*d+36)*B+4*(1-d).sq();
 I res=((4*A*d3*L+k2)*A+k1)*A-4*B*(1+B).sq();
 return res.l>0||res.h<0;
}
