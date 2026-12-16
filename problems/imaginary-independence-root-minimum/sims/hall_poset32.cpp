// A32: general Hall-cut matching cap via arc compatibility; singleton free SCCs.
// First generate forced_hall32_base5.hpp and forced_hall32_bounds.hpp as documented.
#include "forced_hall32_bounds.hpp"
#include <fstream>
using U64=uint64_t;
U64 canonical(const Rows& P){
 int k=P.size();Rows pred(k);for(int i=0;i<k;i++)for(int j=0;j<k;j++)if(P[i]>>j&1)pred[j]|=1<<i;
 Rows col(k); // canonical equitable colors, including in/out sizes initially.
 vector<Rows> signature(k);for(int i=0;i<k;i++)signature[i]={pc(pred[i]),pc(P[i])};
 auto refine=[&](){auto S=signature;sort(S.begin(),S.end());S.erase(unique(S.begin(),S.end()),S.end());Rows c(k);for(int i=0;i<k;i++)c[i]=lower_bound(S.begin(),S.end(),signature[i])-S.begin();return c;};
 col=refine();for(;;){for(int i=0;i<k;i++){signature[i]=Rows(1+2*k);signature[i][0]=col[i];for(int j=0;j<k;j++){if(pred[i]>>j&1)signature[i][1+col[j]]++;if(P[i]>>j&1)signature[i][1+k+col[j]]++;}}Rows c=refine();if(c==col)break;col=c;}
 vector<Rows> groups(k);for(int i=0;i<k;i++)groups[col[i]].push_back(i);Rows perm;U64 best=numeric_limits<U64>::max();
 function<void(int,int)> rec=[&](int g,int used){if(g==k){assert(int(perm.size())==k);U64 x=0;for(int i=0;i<k;i++)for(int j=0;j<k;j++)if(P[perm[i]]>>perm[j]&1)x|=U64(1)<<(k*i+j);best=min(best,x);return;}
  if(pc(used)==int(groups[g].size())){rec(g+1,0);return;}
  for(int j=0;j<int(groups[g].size());j++)if(!(used>>j&1)){int v=groups[g][j];bool skip=false;for(int z=0;z<j;z++)if(!(used>>z&1)){int w=groups[g][z];if(P[v]==P[w]&&pred[v]==pred[w]){skip=true;break;}}if(skip)continue;perm.push_back(v);rec(g,used|(1<<j));perm.pop_back();}
 };rec(0,0);return best;
}
Rows decode(U64 x,int k){Rows P(k);for(int i=0;i<k;i++)P[i]=(x>>(k*i))&((1<<k)-1);return P;}
vector<U64> posets(int k){vector<U64> keys{0};for(int n=0;n<k;n++){unordered_set<U64> next;for(U64 key:keys){Rows P=decode(key,n),pred(n);for(int i=0;i<n;i++)for(int j=0;j<n;j++)if(P[i]>>j&1)pred[j]|=1<<i;for(int I=0;I<(1<<n);I++){bool ideal=true;for(int j=0;j<n;j++)if((I>>j&1)&&(pred[j]&~I)){ideal=false;break;}if(!ideal)continue;Rows X=P;X.push_back(0);for(int i=0;i<n;i++)if(I>>i&1)X[i]|=1<<n;next.insert(canonical(X));}}keys.assign(next.begin(),next.end());sort(keys.begin(),keys.end());cerr<<"POSET "<<n+1<<" "<<keys.size()<<endl;}return keys;}
// All present arcs of a crossing matching are exactly a clique in this graph:
// distinct actual row/column endpoints, and neither head <= the other's tail.
struct ArcGraph{
 Rows P;vector<pair<int,int>> E;vector<uint32_t> adj;uint32_t required=0;vector<int> optional;
 ArcGraph(Rows p):P(move(p)){int k=P.size();for(int i=0;i<k;i++)for(int j=0;j<k;j++)if(P[i]>>j&1){int e=E.size();E.push_back({i,j});bool cover=true;for(int z=0;z<k;z++)if((P[i]>>z&1)&&(P[z]>>j&1)){cover=false;break;}if(cover)required|=1u<<e;else optional.push_back(e);}adj.resize(E.size());for(int e=0;e<int(E.size());e++)for(int f=e+1;f<int(E.size());f++){auto[a,b]=E[e];auto[c,d]=E[f];if(a!=c&&b!=d&&b!=c&&d!=a&&!(P[b]>>c&1)&&!(P[d]>>a&1)){adj[e]|=1u<<f;adj[f]|=1u<<e;}}}
 bool clique(uint32_t S,int t)const{if(!t)return true;if(pc(S)<t)return false;while(S){int e=bit(S);S&=S-1;if(clique(S&adj[e],t-1))return true;if(pc(S)<t)return false;}return false;}
 bool add_ok(uint32_t S,int e,int cap)const{return !clique(S&adj[e],cap);}
 Rows matrix(uint32_t S)const{Rows D(P.size());for(int i=0;i<int(D.size());i++)D[i]=1<<i;for(;S;S&=S-1){auto[a,b]=E[bit(S)];D[a]|=1<<b;}return D;}
};
struct ProfileBase:ExtendedBase{
 using ExtendedBase::ExtendedBase;
 // Exact scalar maxima of each mark clique contribution for t=1,2.
 array<ll,3> exact2(V L)const{ll scalar[3][16][16];for(int t=1;t<=2;t++)for(int s=0;s<=q;s++)for(int k=0;k<=r;k++)scalar[t][s][k]=dot(L,T[s+t][k]);array<ll,3> mx;mx.fill(numeric_limits<ll>::min());ll g1[256],g2[256];int ms[256];for(int U:reps()){if(pc(U)>r-1)continue;for(int S=0;S<n;S++){int k=pc(U&~dn[S]);ms[S]=sz[S]+k;g1[S]=scalar[1][sz[S]][k];g2[S]=scalar[2][sz[S]][k];}for(int b=1;b<n;b<<=1)for(int a=0;a<n;a+=2*b)for(int j=a;j<a+b;j++){ms[j+b]=max(ms[j+b],ms[j]);g1[j+b]+=g1[j];g2[j+b]+=g2[j];}for(int A=0;A<n;A++){if(ms[A]+1<=r&&sz[A]+1<=q)mx[1]=max(mx[1],g1[A]);if(ms[A]+2<=r&&sz[A]+2<=q)mx[2]=max(mx[2],g2[A]);}}return mx;}
 // Edge-count profiles of triangle-free mark graphs; no assumption on universal vertices.
 pair<int,ll> profiles(int emask,bool exact=true){residue();ll mg=numeric_limits<ll>::max();V L=direction(target,(sqrt(5.)-1)/2),L2=direction(target,(sqrt(5.)+1)/2);auto check=[&](V dir,ll m1,ll m2){ll goal=dot(dir,target);for(int e=1;e<=4;e++)if(emask>>e&1){ll g=goal-h*m1-e*m2;if(g>0){emask^=1<<e;mg=min(mg,g);}}};
  int used=0;Rows order(q);iota(order.begin(),order.end(),0);sort(order.begin(),order.end(),[&](int a,int b){return abs(2*pc(d[a])-r)<abs(2*pc(d[b])-r);});
  for(int j=0;j<=3&&emask;j++){if(j)used|=1<<order[j-1];auto G=groups_by_rows(used);if(G.size()>5)break;ll m1=upper(L,1,G).first,m2=upper(L,2,G).first;check(L,m1,m2);}
  if(emask&&exact){auto M=exact2(L);check(L,M[1],M[2]);if(emask){auto N=exact2(L2);check(L2,N[1],N[2]);}if(emask){for(int a=-2;a<=2&&emask;a++)if(a){V D{};for(int i=0;i<4;i++)D[i]=2*L[i]+a*L2[i];auto M=exact2(D);check(D,M[1],M[2]);}}}
  return {emask,mg};
 }
};
int main(int argc,char**argv){assert(argc>=3);init();int q=atoi(argv[1]),cap=atoi(argv[2]),r=12;assert((q==7||q==8)&&cap>=1&&cap<=3);auto keys=posets(q);int start=argc>3?atoi(argv[3]):0,end=argc>4?atoi(argv[4]):keys.size();assert(start>=0&&end<=int(keys.size())&&start<end);int emask=q==7?30:6;uint64_t count=0;array<uint64_t,5> open{};ll minGap=numeric_limits<ll>::max();for(int pi=start;pi<end;pi++){ArcGraph A(decode(keys[pi],q));if(A.clique(A.required,cap+1))continue;unordered_set<Key,Hash> seen;function<void(int,uint32_t)> rec=[&](int j,uint32_t S){if(j==int(A.optional.size())){Rows D=A.matrix(S);if(!seen.insert(key(D,r)).second)return;ProfileBase B(D,r);auto [mask,gap]=B.profiles(emask);count++;minGap=min(minGap,gap);if(mask){for(int e=1;e<=4;e++)if(mask>>e&1)open[e]++;cout<<"OPEN "<<pi<<" mask="<<mask<<" D";for(int d:D)cout<<" "<<d;cout<<endl;}return;}int e=A.optional[j];rec(j+1,S);if(A.add_ok(S,e,cap))rec(j+1,S|(1u<<e));};rec(0,A.required);if((pi-start)%100==0||pi+1==end){cout<<"POS "<<pi<<" count="<<count<<" open";for(auto v:open)cout<<" "<<v;cout<<" min="<<minGap<<endl;}}cout<<"DONE "<<start<<":"<<end<<" count="<<count<<" open";for(auto v:open)cout<<" "<<v;cout<<" min="<<minGap<<endl;}
