// Depends on A141's exact outward interval arithmetic and peak reduction.
#pragma GCC diagnostic push
#pragma GCC diagnostic ignored "-Wreturn-type"
#define main wrong_contact_main
#include "heptagon_wrong_contact141.cpp"
#undef main
#pragma GCC diagnostic pop
struct Far {V Y,A,G; I u,z;};
// Correct-side C singleton: root z=1/v > 6/5 (A141).
Far far(const Peak&T,V r,V P){
 I sb=pos(cross(r,T.b)),cb=pos(dot(r,T.b)),J=pos(dot(r,P));
 I Vmax=sb/(1+cb),cot=cb/sb,xp=-dot(perp(r),P),delta=1-xp-T.hb/sb;
 needpos(delta);I zmax=rt(2*Vmax/J-1),lo=I::rat(6,5);
 needpos(J*zmax-delta);
 I z=I::raw(lo.l,zmax.h);
 auto poly=[&](I w){I a=J*(1+sq(w))/2;return 2*w*delta*(1+sq(a))-J*(1+3*sq(w)+sq(a)*(sq(w)-1)-J*cot*sq(1+sq(w)));};
 ll l=z.l,h=z.h;
 for(int i=0;i<20 && h-l>1;i++){
  ll m=l+(h-l)/2;I w=I::pt(m);
  if(m>zmax.l){h=m;continue;}
  if(poly(w).l>0)l=m;else h=m;
 }
 ll low=l;l=z.l;h=z.h;
 for(int i=0;i<20 && h-l>1;i++){
  ll m=l+(h-l)/2;I w=I::pt(m);
  if(poly(w).h<0)h=m;else l=m;
 }
 z=I::raw(low,h);needzero(poly(z));
 I u=J*(1+sq(z))/2;needpos(Vmax-u);needpos(4*sq(z)-(1+sq(u))*(1+sq(z)));
 I H=2*sq(u)/(z*(1+sq(u))),x=H*cot-T.hb/sb;
 V Y=H*r-x*perp(r),A=rot(r,n(u)),G=rot(r,conj(n(1/z)));
 needge(dot(perp(T.b),T.F-Y));
 return {Y,A,G,u,z};
}
void test(const std::array<I,4>&box){
 Geo g=geom(box);supports(g);auto [T,B,c,d,r,s,P,Q,R,Z,lP,lZ]=g;(void)lP;(void)lZ;
 Far f=far(T,r,P);Peak reflected=peak(B.q,B.p);
 V sr=rot(d,conj(s)),Zr=rot(d,conj(Z));Far k=far(reflected,sr,Zr);
 V X=rot(d,conj(k.Y)),Y=f.Y;
 V A2=rot(d,conj(k.A)),G2=rot(d,conj(k.G));
 V L=(-1/pos(norm(Y-X)))*perp(Y-X);needpos(cross(c,L));needpos(cross(L,T.b));
 needpos(cross(A2,L));needpos(cross(L,f.A));
 I h=dot(L,X);std::array<V,11> verts={P,Q,R,Z,T.N,T.F,rot(c,B.N),rot(c,B.F),V{0,0},X,Y};
 for(V v:verts){needge(h-dot(L,v));needge(dot(f.A,Y-v));needge(dot(f.G,P-v));needge(dot(A2,X-v));needge(dot(G2,Z-v));}
 I HP=pos(h-dot(L,P)),HZ=pos(h-dot(L,Z));I gap=pos(dot(perp(L),Z-P));I a=pos(1-gap);
 if((27*HP*HZ*(1-sq(a))-8*a*sq(a)).l>0)throw Reject{"height product"};
 I cap=I::pt(std::min(a.h,S));
 for(int it=0;it<8;it++){
   if(cap.h>=S)break;
   I d1=HZ-cap*HP,d2=HP-cap*HZ;
   I Dmax=4;
   if(d1.l>0&&d2.l>0){I DD=sq(1+cap)*(1+cap*sq(HP-HZ)/(d1*d2));Dmax=I::pt(std::min(4*S,DD.h));}
   I nxt=a/(1+2*(1-sq(cap))/Dmax);
   ll m=std::min(cap.h,nxt.h);if(m<=0)throw Reject{"m bound"};
   cap=I::pt(m);
   if((HP*HZ-4*cap*sq(cap)/sq(1+cap)).l>0)throw Reject{"tight height product"};
 }
 I Pprod=HP*HZ,Bdiff=sq(HP-HZ),AA=pos(6-2*a-Pprod),BB=2*(4*a-sq(a)-Bdiff),CC=Pprod+2*(sq(a)+Bdiff);
 I root=rt(sq(BB)-4*AA*CC);bool possible=false;
 for(I M:{(BB-root)/(2*AA),(BB+root)/(2*AA)}){
   try{M=clip(M,I::raw(0,cap.h));needpos(M);needpos(a-M);needge(M-HP);needge(M-HZ);needpos(Pprod-M*sq(M));needge(4*M*sq(M)-Pprod*sq(1+M));
   needzero(2*M*sq(M)-(2*a+Pprod)*sq(M)+Pprod);possible=true;
   }catch(Reject){}
 }
 if(!possible)throw Reject{"quadratic-cubic"};
}
struct Box13{std::array<I,4>x;int depth;};
int main(int argc,char**argv){
 int shards=argc>1?std::atoi(argv[1]):16,shard=argc>2?std::atoi(argv[2]):0;ll maxvisit=argc>3?std::atoll(argv[3]):0;assert(shards>0&&shard>=0&&shard<shards);
 ll max=I::rat(3,5).h;I all=I::raw(0,max),a=I::raw(ll(W(max)*shard/shards),ll(W(max)*(shard+1)/shards));std::vector<Box13>stack={{{a,all,all,all},0}};std::map<std::string,ll>count;ll visited=0;int maxdepth=0;
 while(!stack.empty()){
  Box13 b=stack.back();stack.pop_back();visited++;maxdepth=std::max(maxdepth,b.depth);
  try{test(b.x);}catch(Reject e){count[e.reason]++;continue;}catch(Split){}
  if(b.depth>=100){std::cerr<<"UNRESOLVED depth "<<b.depth;for(auto x:b.x)std::cerr<<" ["<<x.l<<","<<x.h<<"]";std::cerr<<"\n";return 2;}
  int k=0;for(int i=1;i<4;i++)if(b.x[i].width()>b.x[k].width())k=i;I v=b.x[k];ll m=(v.l+v.h)/2;if(m<=v.l||m>=v.h)return 3;Box13 l=b,h=b;l.depth++;h.depth++;l.x[k]=I::raw(v.l,m);h.x[k]=I::raw(m,v.h);stack.push_back(l);stack.push_back(h);count["split"]++;
  if(maxvisit&&visited>=maxvisit){std::cerr<<"INCOMPLETE visited "<<visited<<" stack "<<stack.size()<<" maxdepth "<<maxdepth<<"\n";return 4;}
 }
 std::cout<<"CERTIFIED all-singletons shard "<<shard<<"/"<<shards<<" visited "<<visited<<" depth "<<maxdepth<<"\n";for(auto [k,v]:count)std::cout<<k<<" "<<v<<"\n";
}
