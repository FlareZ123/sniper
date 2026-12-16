// Exact q=14 extension. Reuse the even-quotient variance-box search.
#define QVAL 14
#define PMIN 11
#define main even_main
#include "even_quotient_fiber25.cpp"
#undef main
#include <set>
int main(){
 Vec l{},u{};for(int missing:{1,2,7})roots(l,u,0,0,missing);
 assert(nodes==9507418&&leaf==56286&&bad==3&&!badexp);
 cout<<"zero nodes="<<nodes<<" pruned="<<prune<<" leaves="<<leaf<<" proper="<<proper<<" exact_paid="<<exact_paid<<" shape_residual="<<bad<<" expanded_wide="<<expand_wide<<"\n";
 for(int missing:{1,2,7}){Vec a{},b{};for(int j=1;j<Q;j++)if(j!=missing)(j<=7?a:b)[j]=3;assert(maxe(energy(a))==0&&maxe(energy(b))==0);}
 int pw[N];pw[0]=1;for(int i=1;i<N;i++)pw[i]=3*pw[i-1];vector<int> loss(3*pw[N-1]);for(int code=0;code<(int)loss.size();code++){Vec n{};int x=code;for(int j=1;j<=N;j++){n[j]=x%3;x/=3;}Energy E=energy(n);loss[code]=maxe(E)>=INF?INF:sum(E);}
 int central[Q],worst[Q]={},triple[Q]={},counts[Q]={},special=0;fill(central,central+Q,Q);set<int> specialMasks;
 for(int z:{1,3,5,9,11,13}){int m=ALL;for(int j:{1,6,8,13})m^=1<<((j*z)%Q-1);specialMasks.insert(m);}assert(specialMasks.size()==3);
 for(int mask=0;mask<=ALL;mask++){
  int o=__builtin_popcount((unsigned)mask);int pc[ALL+1]={};Vec n{};for(int j=1;j<Q;j++)n[j]=(mask>>(j-1)&1?1:2);Energy E=energy(n);int c=count(E.begin(),E.end(),0);central[o]=min(central[o],c);counts[o]++;
  if((o==5&&c<10)||(o==6&&c<13))for(int j=1;j<Q;j++)if(mask>>(j-1)&1)assert(j%2==0);
  for(int A=1;A<=ALL;A++){int j=__builtin_ctz((unsigned)A);pc[A]=pc[A^(1<<j)]+n[j+1]*pw[j];}
  int best=INF;for(int A=1;A<ALL;A+=2)best=min(best,loss[pc[A]]+loss[pc[ALL^A]]);worst[o]=max(worst[o],best);
  if(o==9&&best>1){assert(best==2&&specialMasks.count(mask));special++;}
  if(o>=11){int target=o==11?7:o==12?3:0;int b=INF;for(int A=1;A<ALL;A+=2){if(loss[pc[A]]>=b)continue;int R=ALL^A,first=R&-R;for(int B=R;B;B=(B-1)&R)if((B&first)&&B!=R){int C=R^B;b=min(b,loss[pc[A]]+loss[pc[B]]+loss[pc[C]]);if(b<=target)goto done;}}done:assert(b<=target);triple[o]=max(triple[o],b);}
 }
 const int cc[]={1,2,3,5,7,7,7,14,14,14,14,14,14,14};const int pp[]={27,26,24,22,20,18,14,10,6,2,0,0,0,0};
 for(int o=0;o<Q;o++){assert(central[o]==cc[o]&&worst[o]==pp[o]);cout<<"o="<<o<<" count="<<counts[o]<<" central="<<central[o]<<" bipart_loss="<<worst[o]<<" triple_bound="<<triple[o]<<"\n";}
 assert(special==3);
 Vec a{},b{};for(int j=1;j<Q;j++){int n=(j==1||j==6||j==8||j==13)?2:1;(j<=5?a:b)[j]=n;}Energy ea=energy(a),eb=energy(b);assert(maxe(ea)<INF&&maxe(eb)<INF&&sum(ea)+sum(eb)==2&&count(ea.begin(),ea.end(),0)>=12&&count(eb.begin(),eb.end(),0)>=12);
 cout<<"three special bipartition masks, explicit representative PASS\n";
}
