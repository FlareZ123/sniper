// Exact rational interval certificate for a local b,bC,T chain.
#define main wrong_contact_main
#pragma GCC diagnostic push
#pragma GCC diagnostic ignored "-Wreturn-type"
#include "heptagon_wrong_contact141.cpp"
#pragma GCC diagnostic pop
#undef main

I nonneg135(I x){return clip(x,I::raw(0,LIM));}
void test135(const std::array<I,4>& box){
 I U=box[0],q=box[1],u=clip(box[2],I::raw(S,U.h)),k=box[3];
 needpos(sq(U)-I::rat(5,2));needpos(U-u);needpos(1-k);
 needpos(1-U*q);
 I p=nonneg135((1-U*q)/(U+q));
 needpos((1+sq(U))*(1+sq(p))-4);
 needpos((1+sq(U))*(1+sq(q))-4);
 // The W-retaining singleton on base 0: exact tie equation implies this cap.
 I K=U/pos(U-q);
 needpos(sq(K)*(2*K+1-sq(p))/(1+sq(p))-sq(U));
 // Equality between bC and T evaluated at common active P,W.
 I e=nonneg135(1-u/U),A=rt((1+sq(q))/(1+sq(u)));
 I delta=e*A,w=q/pos(1-delta),kap=2*sq(U)/(1+sq(U));
 needpos(kap*q-w);needpos(w-q);
 // P precedes N on 0, so H>=kap*q. Equivalent after cancellation to:
 needge((1+sq(q))*(1+sq(u))-sq(1+u/U));
 needpos((1+sq(u))*(1+sq(w))-4);
 // b-singleton, same P contact, other active point Z on C.
 // Exact tie identity E(k,u)=w^2, 0<k<1, stable branch.
 I uu=sq(u),kk=sq(k),a=k*u;
 I fac=2*k+1-kk*uu;needpos(fac);
 needzero(sq(w)*sq(1+kk*uu)-kk*(1+uu)*fac);
 needpos(kk*uu*(k+3)-3*k-1); // D_s<4 after cancelling (k-1)
 I v2=fac/(pos(kk)*(1+uu));v2=nonneg135(v2);
 needpos(sq(a)-v2);needpos(1-sq(a)*v2);
 needpos(4-(1+sq(a))*(1+v2));
 I hb=2*U*sq(q)/(1+sq(q)),H=2*w*uu/(1+uu),J=2*k*u*fac/sq(k+1),Jw=2*u*sq(w)/(1+sq(w));
 needpos(J-sq(H));needge(Jw-J);needge(hb-Jw);needpos(hb-J);
 // Stable upper bound on the height deficit relative to h_b, avoiding
 // cancellation near a coincident tie. Both summands are nonnegative.
 I R1=e*nonneg135(1+sq(q)-2*A+e*sq(A))/(sq(1-delta)+sq(q));
 I R2=sq(1-k)*nonneg135(k*uu-1)/(pos(k)*(k+1)*(1+uu));
 // (h_b-J)/h_b <= R1+R2. The direct bound is also valid.
 I deficit=clip((hb-J)/pos(hb),I::raw(0,std::min(S,(R1+R2).h)));
 I betaSin=2*w/(1+sq(w));
 if((hb*betaSin-4*deficit).l>0)throw Reject{"uniform Z bound"};
}
struct Box135{std::array<I,4>x;int depth;};
int main(int argc,char**argv){
 int shards=argc>1?std::atoi(argv[1]):16,shard=argc>2?std::atoi(argv[2]):0;ll maxvisit=argc>3?std::atoll(argv[3]):0;assert(shards>0&&shard>=0&&shard<shards);
 ll lo=I::rat(79,50).l,hi=I::rat(23,10).h,span=hi-lo;
 I U=I::raw(lo+ll(W(span)*shard/shards),lo+ll(W(span)*(shard+1)/shards));
 std::vector<Box135>stack={{{U,I::raw(I::rat(1,10).l,I::rat(50,79).h),I::raw(S,hi),I::raw(I::rat(1,3).l,S)},0}};
 std::map<std::string,ll>count;ll visited=0;int maxdepth=0;
 while(!stack.empty()){
  Box135 b=stack.back();stack.pop_back();visited++;maxdepth=std::max(maxdepth,b.depth);
  try{test135(b.x);}catch(Reject e){count[e.reason]++;continue;}catch(Split){}
  if(b.depth>=100){std::cerr<<"UNRESOLVED depth "<<b.depth;for(auto x:b.x)std::cerr<<" ["<<x.l<<","<<x.h<<"]";std::cerr<<"\n";return 2;}
  int k=0;for(int i=1;i<4;i++)if(b.x[i].width()>b.x[k].width())k=i;I v=b.x[k];ll m=(v.l+v.h)/2;if(m<=v.l||m>=v.h)return 3;Box135 l=b,h=b;l.depth++;h.depth++;l.x[k]=I::raw(v.l,m);h.x[k]=I::raw(m,v.h);stack.push_back(l);stack.push_back(h);count["split"]++;
  if(maxvisit&&visited>=maxvisit){std::cerr<<"INCOMPLETE visited "<<visited<<" stack "<<stack.size()<<" maxdepth "<<maxdepth<<"\n";return 4;}
 }
 std::cout<<"CERTIFIED exterior b-chain shard "<<shard<<"/"<<shards<<" visited "<<visited<<" depth "<<maxdepth<<"\n";for(auto [k,v]:count)std::cout<<k<<" "<<v<<"\n";
}
