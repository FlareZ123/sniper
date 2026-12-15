#pragma GCC diagnostic push
#pragma GCC diagnostic ignored "-Wreturn-type"
#define main wrong_contact_main
#include "heptagon_wrong_contact141.cpp"
#undef main
#pragma GCC diagnostic pop
I farPoly(I z,I J,I delta,I cot){I u=J*(1+sq(z))/2;return 2*z*delta*(1+sq(u))-J*(1+3*sq(z)+sq(u)*(sq(z)-1)-J*cot*sq(1+sq(z)));}
void test(const std::array<I,3>&box){
 Peak T=peak(box[0],box[1]);V r=n(box[2]),ns=(1/pos(norm(T.P)))*V{-T.P.y,T.P.x};
 needpos(cross(r,T.wr));needpos(cross(T.wl,ns));needpos(cross(r,ns));needge(dot(r,T.Q));needpos(I::rat(13,50)-cross(r,ns));
 I sb=pos(cross(r,T.b)),cb=pos(dot(r,T.b)),J=pos(dot(r,T.P)),Vmax=sb/(1+cb),cot=cb/sb,xp=-dot(perp(r),T.P),delta=1-xp-T.hb/sb;
 needpos(delta);I z0=I::rat(6,5),u0=J*(1+sq(z0))/2;
 // A stationary stable singleton has z>1/sqrt(3), u=J(1+z^2)/2<Vmax.
 // On the cone D(z) decreases and F increases on the stable subinterval.
 // If z0 is in cone and unstable or below root, then no root <=z0.
 I stable=4*sq(z0)-(1+sq(u0))*(1+sq(z0));
 if((Vmax-u0).l>0&&(stable.h<=0||farPoly(z0,J,delta,cot).l>0))throw Reject{"z above 6/5"};
 I zupper=rt(2*Vmax/J-1),lo=I::rat(57,100);
 I z=I::raw(lo.l,std::min(z0.h,zupper.h)),u=J*(1+sq(z))/2;
 needpos(Vmax-u);needpos(4*sq(z)-(1+sq(u))*(1+sq(z)));needzero(farPoly(z,J,delta,cot));
 // Necessary supports of the C triangle, even though no S geometry is used.
 I H=2*sq(u)/(z*(1+sq(u))),x=H*cot-T.hb/sb;V Y=H*r-x*perp(r),A=rot(r,n(u)),G=rot(r,conj(n(1/z)));
 needpos(cross(-ns,G));needge(cross(G,T.pb));needge(dot(perp(T.b),T.F-Y));
 for(V p:{T.P,T.Q,T.N,T.F,V{0,0}}){needge(dot(A,Y-p));needge(dot(G,T.P-p));}
}
struct Box3 {std::array<I,3> x;int depth;};
int main(int argc,char**argv){
 int shards=argc>1?std::atoi(argv[1]):16,shard=argc>2?std::atoi(argv[2]):0;ll maxvisit=argc>3?std::atoll(argv[3]):0;assert(shards>0&&shard>=0&&shard<shards);
 ll max=I::rat(3,5).h;I all=I::raw(0,max),a=I::raw(ll(W(max)*shard/shards),ll(W(max)*(shard+1)/shards));std::vector<Box3>stack={{{a,all,all},0}};std::map<std::string,ll>count;ll visited=0;int maxdepth=0;
 while(!stack.empty()){
  Box3 box=stack.back();stack.pop_back();visited++;maxdepth=std::max(maxdepth,box.depth);
  try{test(box.x);}catch(Reject e){count[e.reason]++;continue;}catch(Split){}
  if(box.depth>=96){std::cerr<<"UNRESOLVED depth "<<box.depth;for(auto x:box.x)std::cerr<<" ["<<x.l<<","<<x.h<<"]";std::cerr<<"\n";return 2;}
  int k=0;for(int i=1;i<3;i++)if(box.x[i].width()>box.x[k].width())k=i;I v=box.x[k];ll m=(v.l+v.h)/2;if(m<=v.l||m>=v.h)return 3;Box3 l=box,h=box;l.depth++;h.depth++;l.x[k]=I::raw(v.l,m);h.x[k]=I::raw(m,v.h);stack.push_back(l);stack.push_back(h);count["split"]++;
  if(maxvisit&&visited>=maxvisit){std::cerr<<"INCOMPLETE visited "<<visited<<" stack "<<stack.size()<<" maxdepth "<<maxdepth<<"\n";return 4;}
 }
 std::cout<<"CERTIFIED far tie shard "<<shard<<"/"<<shards<<" visited "<<visited<<" depth "<<maxdepth<<"\n";for(auto [k,v]:count)std::cout<<k<<" "<<v<<"\n";
}
