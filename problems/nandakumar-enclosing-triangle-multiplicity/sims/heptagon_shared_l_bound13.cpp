// Three-variable high-D shared-L exclusion; no singleton root solve.
#pragma GCC diagnostic push
#pragma GCC diagnostic ignored "-Wreturn-type"
#define main wrong_contact_main
#include "heptagon_wrong_contact141.cpp"
#undef main
#pragma GCC diagnostic pop
void test(const std::array<I,3>&box){
 Peak T=peak(box[0],box[1]);V P=T.P,Q=T.Q;I lp=pos(norm(P));V s=(1/lp)*perp(P);
 V ds=n(box[2]),r=rot(s,conj(ds));I sd=ds.y,cd=ds.x;
 needpos(sd);needpos(I::rat(13,50)-sd);needpos(r.y);needpos(cross(r,T.t));needpos(cross(T.t,s));
 for(V w:{T.wl,T.wr}){needpos(cross(r,w));needpos(cross(w,s));}
 needge(dot(r,Q));
 // beta=b-r=(b-s)+Delta.  Use the known angle Delta directly.
 V bs=rot(T.b,conj(s)),br=rot(bs,ds);needpos(bs.y);needpos(bs.x);I sb=pos(br.y),cb=pos(br.x);
 I Vmax=sb/(1+cb),J0=lp*sd,L1=T.hb/sb;
 needpos(J0);I delta=1-lp*cd-L1;needpos(delta);
 I cap=2*Vmax-J0;needpos(cap);needpos(2*Vmax-(1+sq(I::rat(6,5)))*J0);
 needpos(J0*cap-sq(delta));
 I hc=2*sq(Vmax)*rt(J0/pos(cap))/(1+sq(Vmax));
 // The actual contact X lies on b and has n(r).X <= hc.
 // Need not find its unique stationary root.
 I L0=norm(Q),Lhi=I::raw(std::min(S,L1.l),std::min(S,L1.h));needge(Lhi-L0);
 // Every possible far-edge endpoint Z=l*e(r) satisfies L0<=l<=Lhi.
 // At either endpoint g(l)=J*G((7/5)*J) is bounded above by
 // substituting the maximal contact height hc.  All angles in (0,pi/2).
 I k=I::rat(7,5),root=rt(2*k-1);
 auto upper=[&](I l){I J=l*sd,A=1/k-k*sq(J);return hc*(A*bs.y+2*J*bs.x)/sb + L1*A*sd+2*sq(J)*root-2*J+2*J*(l-L1)*cd;};
 if(upper(L0).h<0&&upper(Lhi).h<0)throw Reject{"convex endpoint"};
}
struct Box13{std::array<I,3>x;int depth;};
int main(int argc,char**argv){
 int shards=argc>1?std::atoi(argv[1]):16,shard=argc>2?std::atoi(argv[2]):0;ll maxvisit=argc>3?std::atoll(argv[3]):0;assert(shards>0&&shard>=0&&shard<shards);
 ll max=I::rat(3,5).h;I all=I::raw(0,max),a=I::raw(ll(W(max)*shard/shards),ll(W(max)*(shard+1)/shards));std::vector<Box13>stack={{{a,all,I::raw(0,I::rat(7,50).h)},0}};std::map<std::string,ll>count;ll visited=0;int maxdepth=0;
 while(!stack.empty()){
  Box13 b=stack.back();stack.pop_back();visited++;maxdepth=std::max(maxdepth,b.depth);
  try{test(b.x);}catch(Reject e){count[e.reason]++;continue;}catch(Split){}
  if(b.depth>=100){std::cerr<<"UNRESOLVED depth "<<b.depth;for(auto x:b.x)std::cerr<<" ["<<double(x.l)/S<<","<<double(x.h)/S<<"]";std::cerr<<"\n";return 2;}
  int k=0;for(int i=1;i<3;i++)if(b.x[i].width()>b.x[k].width())k=i;I v=b.x[k];ll m=(v.l+v.h)/2;if(m<=v.l||m>=v.h)return 3;Box13 l=b,h=b;l.depth++;h.depth++;l.x[k]=I::raw(v.l,m);h.x[k]=I::raw(m,v.h);stack.push_back(l);stack.push_back(h);count["split"]++;
  if(maxvisit&&visited>=maxvisit){std::cerr<<"INCOMPLETE visited "<<visited<<" stack "<<stack.size()<<" maxdepth "<<maxdepth<<"\n";return 4;}
 }
 std::cout<<"CERTIFIED shared-L shard "<<shard<<"/"<<shards<<" visited "<<visited<<" depth "<<maxdepth<<"\n";for(auto [k,v]:count)std::cout<<k<<" "<<v<<"\n";
}
