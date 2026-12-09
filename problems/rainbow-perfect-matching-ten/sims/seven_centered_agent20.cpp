#include <algorithm>
#include <array>
#include <cassert>
#include <climits>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <vector>
#include <unordered_map>
#include <cstring>
using namespace std;
constexpr int N=12,C=9,V=(1<<N)-1,INF=100000000,W=132,NE=63;
using Mask=uint64_t;using Bits=array<uint64_t,W>;using Perm=array<int,N>;
struct Cover {int c; array<int,7> edges; int nb[N]{}; Mask mask=0;};
struct Event {Bits e{},h{};int u=0;};
vector<Cover> allC[C];vector<Event> allE[C];
int eid[N][N],ea[NE],eb[NE],em[NE],P=0;Bits edge[NE];int degree[C][N];
inline int bit(int x){return __builtin_ctz((unsigned)x);}inline int pop(int x){return __builtin_popcount((unsigned)x);}
bool allowed(int a,int b){return a!=b&&eid[a][b]>=0;}
void pm(int rem,vector<int>&es){if(!rem){assert(P<W*64);for(int e:es)edge[e][P>>6]|=Mask(1)<<(P&63);P++;return;}int a=bit(rem);rem^=1<<a;for(int z=rem;z;z&=z-1){int b=bit(z);if(allowed(a,b)){es.push_back(eid[a][b]);pm(rem^(1<<b),es);es.pop_back();}}}
void matching(int rem,Cover&x,int i,vector<Cover>&out){if(!rem){assert(i==7);x.mask=0;for(int e:x.edges)x.mask|=Mask(1)<<e;out.push_back(x);return;}int a=bit(rem);rem^=1<<a;for(int z=rem;z;z&=z-1){int b=bit(z);if(allowed(a,b)){x.edges[i]=eid[a][b];x.nb[a]=1<<b;x.nb[b]=1<<a;matching(rem^(1<<b),x,i+1,out);x.nb[a]=x.nb[b]=0;}}}
void star(int c,const vector<int>&ct,int ix,int rem,Cover&x,int i,vector<Cover>&out){if(ix==(int)ct.size()){matching(rem,x,i,out);return;}int a=ct[ix],k=degree[c][a];for(int S=rem;S;S=(S-1)&rem)if(pop(S)==k){bool ok=true;int j=i;for(int q=S;q;q&=q-1){int b=bit(q);if(!allowed(a,b)){ok=false;break;}x.edges[j++]=eid[a][b];}if(!ok)continue;x.nb[a]=S;for(int q=S;q;q&=q-1)x.nb[bit(q)]=1<<a;star(c,ct,ix+1,rem^S,x,j,out);x.nb[a]=0;for(int q=S;q;q&=q-1)x.nb[bit(q)]=0;}}
vector<Cover> gen(int c){vector<Cover> out;Cover x{};x.c=c;vector<int>ct;int rem=V;for(int v=0;v<N;v++)if(degree[c][v]>1){ct.push_back(v);rem^=1<<v;}star(c,ct,0,rem,x,0,out);return out;}
Event events(const Cover&x){Event y;Bits one{};for(int e:x.edges)for(int i=0;i<W;i++){y.h[i]|=y.e[i]&edge[e][i];y.e[i]|=one[i]&edge[e][i];one[i]|=edge[e][i];}for(auto z:y.e)y.u+=__builtin_popcountll(z);return y;}
struct Sym {Perm v;array<int,C> c;};
Sym ident(){Sym g;iota(g.v.begin(),g.v.end(),0);iota(g.c.begin(),g.c.end(),0);return g;}
Sym starSwap(int a,int b){auto g=ident();swap(g.v[a],g.v[b]);swap(g.c[a],g.c[b]);return g;}
Mask mapmask(const Cover&x,const Sym&g){Mask m=0;for(int e:x.edges){int f=eid[g.v[ea[e]]][g.v[eb[e]]];assert(f>=0);m|=Mask(1)<<f;}return m;}
struct Key{Mask mask;int c;bool operator==(const Key&o)const{return mask==o.mask&&c==o.c;}};
struct Hash{size_t operator()(const Key&k)const{return hash<Mask>{}(k.mask)^(uint64_t(k.c)*0x9e3779b97f4a7c15ULL);}};
vector<vector<int>> orbits(const vector<const Cover*>&list,const vector<Sym>&gs){unordered_map<Key,int,Hash> idx;for(int i=0;i<(int)list.size();i++)assert(idx.emplace(Key{list[i]->mask,list[i]->c},i).second);vector<bool>seen(list.size());vector<vector<int>>out;for(int i=0;i<(int)list.size();i++)if(!seen[i]){vector<int> q{i};seen[i]=true;for(size_t at=0;at<q.size();at++){auto&z=*list[q[at]];for(auto&g:gs){int j=idx.at({mapmask(z,g),g.c[z.c]});if(!seen[j]){seen[j]=true;q.push_back(j);}}}out.push_back(move(q));}return out;}
vector<Sym> symmetries; // nonstar vertex / P3 color group, star vertices fixed
vector<Sym> stabilizer(const Cover&x){vector<Sym> gs;vector<pair<int,int>> vv;
 for(int a=0;a<N;a++)if(degree[x.c][a]>1){vector<int> ls;for(int z=x.nb[a]&127;z;z&=z-1)ls.push_back(bit(z));for(int i=1;i<(int)ls.size();i++)gs.push_back(starSwap(ls[i-1],ls[i]));}
 for(int a=0;a<7;a++)if(pop(x.nb[a])==1){int b=bit(x.nb[a]);if(a<b&&b<7&&pop(x.nb[b])==1)vv.push_back({a,b});}
 for(auto [a,b]:vv)gs.push_back(starSwap(a,b));for(int i=1;i<(int)vv.size();i++){auto g=starSwap(vv[i-1].first,vv[i].first);swap(g.v[vv[i-1].second],g.v[vv[i].second]);swap(g.c[vv[i-1].second],g.c[vv[i].second]);gs.push_back(g);}
 for(auto s:symmetries){if(s.c[x.c]!=x.c)continue;do{for(int j=0;j<7;j++)s.c[j]=s.v[j];if(s.c[x.c]==x.c&&mapmask(x,s)==x.mask){gs.push_back(s);break;}}while(next_permutation(s.v.begin(),s.v.begin()+7));}
 for(auto&g:gs)assert(g.c[x.c]==x.c&&mapmask(x,g)==x.mask);return gs;}
int mode=0;
int pairweight(const Cover&x,const Cover&y,const Event&xe,const Event&ye){int I=0,J=0;for(int i=0;i<W;i++){Mask z=xe.e[i]&ye.e[i];I+=__builtin_popcountll(z);J+=__builtin_popcountll(z&(xe.h[i]|ye.h[i]));}int upper=I-J;
 if(mode){Mask forbidden=x.mask|y.mask;auto ok=[&](int e){return e>=0&&!(forbidden>>e&1);};uint8_t A[NE][NE]{};int total=0;
 for(int i=0;i<7;i++)for(int j=i+1;j<7;j++){int a=x.edges[i],b=x.edges[j];if(em[a]&em[b])continue;int m=em[a]|em[b];for(int k=0;k<7;k++)for(int l=k+1;l<7;l++){int c=y.edges[k],d=y.edges[l];if((em[c]&em[d])||(m&(em[c]|em[d])))continue;int rem=V^(m|em[c]|em[d]),u=bit(rem);for(int z=rem^(1<<u);z;z&=z-1){int v=bit(z),r=rem^(1<<u)^(1<<v),p=bit(r),q=bit(r^(1<<p)),e=eid[u][v],f=eid[p][q];if(ok(e)&&ok(f)){++A[e][f];++A[f][e];total++;}}}}
 assert(total==I-J);
 // Each residual edge belongs to one color. Bound its same-color A-weight via
 // the two largest/three largest incidence weights at each remaining vertex.
 int sum=0,bc[NE][C];for(int e=0;e<NE;e++)if(ok(e)){int top[N][3]{},t6[6]{};for(int f=0;f<NE;f++)if(A[e][f]){int b=A[e][f];for(int l=0;l<6;l++)if(b>t6[l])swap(b,t6[l]);for(int v:{ea[f],eb[f]}){int a=A[e][f];for(int l=0;l<3;l++)if(a>top[v][l])swap(a,top[v][l]);}}
 int base=0;for(int v=0;v<N;v++)base+=top[v][0];int best=0;
 for(int c=0;c<C;c++){bc[e][c]=-INF;if(c==x.c||c==y.c)continue;if(degree[c][ea[e]]>1&&degree[c][eb[e]]>1)continue;int val=base;for(int v=0;v<N;v++)for(int j=1;j<degree[c][v];j++)val+=top[v][j];int cap=7-max(degree[c][ea[e]],degree[c][eb[e]]);bc[e][c]=min(val/2,accumulate(t6,t6+cap,0));best=max(best,bc[e][c]);}
 sum+=best;}
 upper=min(upper,sum/2);
 if(mode>=3){struct Z{const Cover*z;int val;};vector<Z> lists[C];int B[NE][C],cb=0;for(int e=0;e<NE;e++)fill(B[e],B[e]+C,-INF);
 for(int c=0;c<C;c++)if(c!=x.c&&c!=y.c){int mx=-1;for(auto&z:allC[c])if(!(z.mask&forbidden)){int val=0,per[7]{};for(int i=0;i<7;i++)for(int j=i+1;j<7;j++){int a=A[z.edges[i]][z.edges[j]];val+=a;per[i]+=a;per[j]+=a;}for(int i=0;i<7;i++)B[z.edges[i]][c]=max(B[z.edges[i]][c],per[i]);mx=max(mx,val);if(mode>=4)lists[c].push_back({&z,val});}if(mx<0)return INF;cb+=mx;}
 upper=min(upper,cb);int bsum=0;for(int e=0;e<NE;e++)if(ok(e)){int mx=-INF;for(int c=0;c<C;c++){bc[e][c]=min(bc[e][c],B[e][c]);mx=max(mx,bc[e][c]);}if(mx<0)return INF;bsum+=mx;}upper=min(upper,bsum/2);
 if(mode>=4){constexpr int D=16;int prices[NE]{},bestScaled=D*upper;int nround=mode==4?16:mode==5?32:64;for(int it=0;it<nround;it++){int counts[NE]{},obj=0;for(int e=0;e<NE;e++)if(ok(e))obj+=prices[e];for(int c=0;c<C;c++)if(c!=x.c&&c!=y.c){int best=INT_MIN;const Cover*chosen=nullptr;for(auto&z:lists[c]){int score=D*z.val;for(int e:z.z->edges)score-=prices[e];if(score>best){best=score;chosen=z.z;}}assert(chosen);obj+=best;for(int e:chosen->edges)counts[e]++;}bestScaled=min(bestScaled,obj);int norm=0;for(int e=0;e<NE;e++)if(ok(e)){int d=counts[e]-1;norm+=d*d;}if(!norm)break;int step=it<8?4:it<16?2:1;for(int e=0;e<NE;e++)if(ok(e))prices[e]+=step*(counts[e]-1);}assert(bestScaled>=0);upper=min(upper,bestScaled/D);}
 }
 if(mode>=2){int total=0;for(int v=0;v<N;v++){int e[9],cs[9],d=0,k=0;for(int c=0;c<C;c++)if(c!=x.c&&c!=y.c)for(int j=0;j<degree[c][v];j++)cs[k++]=c;for(int w=0;w<N;w++)if(ok(eid[v][w]))e[d++]=eid[v][w];assert(d==k&&d<=9);int dp[512];fill(dp,dp+(1<<d),-INF);dp[0]=0;for(int S=1;S<(1<<d);S++){int c=cs[pop(S)-1];for(int z=S;z;z&=z-1){int i=bit(z);if(bc[e[i]][c]>=0&&dp[S^(1<<i)]>=0)dp[S]=max(dp[S],dp[S^(1<<i)]+bc[e[i]][c]);}}if(dp[(1<<d)-1]<0)return INF;total+=dp[(1<<d)-1];}upper=min(upper,total/4);}
 }
 return 8*(3*I-upper)-3*(xe.u+ye.u);
}
int partnerDual(const Cover&x,const vector<const Cover*>&list,const vector<int>&weights,int rounds){vector<int> ids[C];vector<int> costs=weights;int p[NE]{},best=-INF;for(int i=0;i<(int)list.size();i++)if(weights[i]<INF)ids[list[i]->c].push_back(i);for(int c=0;c<C;c++)if(c!=x.c&&ids[c].empty())return INF;
 auto eval=[&](int*counts){int obj=accumulate(p,p+NE,0);if(counts)fill(counts,counts+NE,0);for(int c=0;c<C;c++)if(c!=x.c){int z=-1;for(int i:ids[c])if(z<0||costs[i]<costs[z])z=i;obj+=costs[z];if(counts)for(int e:list[z]->edges)counts[e]++;}return obj;};
 for(int it=0;it<rounds;it++){int counts[NE];best=max(best,eval(counts));int norm=0,d[NE]{};int step=it<rounds/4?16:it<rounds/2?8:it<3*rounds/4?4:1;for(int e=0;e<NE;e++)if(!(x.mask>>e&1)){int v=1-counts[e];d[e]=step*v;p[e]+=d[e];norm+=v*v;}if(!norm)break;for(int i=0;i<(int)list.size();i++){int v=0;for(int e:list[i]->edges)v+=d[e];costs[i]-=v;}}
 return max(best,eval(nullptr));}
int h[C][N][1<<N];int localDP(int v,const vector<int>&cs,int i,int mask,int*memo){if(i==(int)cs.size())return mask?INF:0;if(memo[mask]!=INT_MAX)return memo[mask];int c=cs[i],k=degree[c][v],ans=INF;for(int S=mask;S;S=(S-1)&mask)if(pop(S)==k&&h[c][v][S]<INF){int t=localDP(v,cs,i+1,mask^S,memo);if(t<INF)ans=min(ans,t+h[c][v][S]);}return memo[mask]=ans;}
int main(int argc,char**argv){int sig=argc>1?atoi(argv[1]):0;int only=argc>2?atoi(argv[2]):-1;mode=argc>3?atoi(argv[3]):0;int rounds=argc>4?atoi(argv[4]):32;int stop=argc>5?atoi(argv[5]):-1;
 vector<pair<int,int>> F,H;switch(sig){case 0:F={{9,10},{10,11},{7,11}};H={{7,8},{8,9}};break;case 1:F={{8,9},{10,11},{7,11}};H={{7,8},{9,10}};break;case 2:F={{9,10},{10,11},{9,11}};H={{7,8},{7,8}};break;case 3:F={{7,8},{10,11},{9,11}};H={{7,8},{9,10}};break;default:abort();}
 fill(&eid[0][0],&eid[0][0]+N*N,-1);int k=0;for(int a=0;a<N;a++)for(int b=a+1;b<N;b++)if(find(F.begin(),F.end(),pair<int,int>{a,b})==F.end()){eid[a][b]=eid[b][a]=k;ea[k]=a;eb[k]=b;em[k]=(1<<a)|(1<<b);k++;}assert(k==NE);vector<int>es;pm(V,es);cerr<<"P="<<P<<'\n';
 for(int c=0;c<C;c++){fill(degree[c],degree[c]+N,1);if(c<7)degree[c][c]=3;else{degree[c][H[c-7].first]=degree[c][H[c-7].second]=2;}allC[c]=gen(c);for(auto&x:allC[c])allE[c].push_back(events(x));cerr<<"covers "<<c<<" "<<allC[c].size()<<'\n';}
 auto g=ident();do{bool ok=true;for(auto [a,b]:F)if(allowed(g.v[a],g.v[b]))ok=false;if(!ok)continue;for(int sw=0;sw<2;sw++){g.c[7]=7+sw;g.c[8]=8-sw;ok=true;for(int c=7;c<9;c++)for(int v=0;v<N;v++)if(degree[c][v]!=degree[g.c[c]][g.v[v]])ok=false;if(ok)symmetries.push_back(g);}}while(next_permutation(g.v.begin()+7,g.v.end()));cerr<<"nonstar symmetries "<<symmetries.size()<<'\n';
 vector<const Cover*> reps;vector<int> sizes;bool same=any_of(symmetries.begin(),symmetries.end(),[](auto&g){return g.c[7]==8;});vector<int> colors={0,7};if(!same)colors.push_back(8);
 for(int c:colors){vector<const Cover*> list;for(auto&x:allC[c])list.push_back(&x);vector<Sym> gs;for(int a=(c==0?1:0);a<6;a++)gs.push_back(starSwap(a,a+1));for(auto&g:symmetries)if(g.c[c]==c)gs.push_back(g);auto os=orbits(list,gs);cerr<<"first orbits color "<<c<<": "<<os.size()<<'\n';for(auto&q:os){reps.push_back(list[q[0]]);sizes.push_back(q.size());}}
 int bestByColor[C];fill(bestByColor,bestByColor+C,INF);
 for(int r=0;r<(int)reps.size();r++){if(only>=0&&r<only)continue;if(stop>=0&&r>=stop)break;if(only>=0&&stop<0&&r!=only)continue;const auto&x=*reps[r];auto xe=events(x);auto gs=stabilizer(x);int mn[C];fill(mn,mn+C,INF);for(int c=0;c<C;c++)for(int v=0;v<N;v++)fill(h[c][v],h[c][v]+(1<<N),INF);vector<const Cover*> list;for(int c=0;c<C;c++)if(c!=x.c)for(auto&y:allC[c])if(!(x.mask&y.mask))list.push_back(&y);auto os=orbits(list,gs);cerr<<"r="<<r<<" color="<<x.c<<" size="<<sizes[r]<<" partners="<<list.size()<<" orbits="<<os.size()<<'\n';
 vector<int> weights(list.size(),INF);for(auto&q:os){const auto&y=*list[q[0]];int w=pairweight(x,y,xe,allE[y.c][&y-allC[y.c].data()]);for(int i:q){weights[i]=w;auto&z=*list[i];mn[z.c]=min(mn[z.c],w);for(int v=0;v<N;v++)h[z.c][v][z.nb[v]]=min(h[z.c][v][z.nb[v]],w);}}
 int simple=0;for(int c=0;c<C;c++)if(c!=x.c){if(mn[c]>=INF){simple=INF;break;}simple+=mn[c];}int best=simple;for(int v=0;v<N;v++){int Q=0;for(int b=0;b<N;b++)if(allowed(v,b)&&!(x.nb[v]>>b&1))Q|=1<<b;vector<int>cs;for(int c=0;c<C;c++)if(c!=x.c)cs.push_back(c);sort(cs.begin(),cs.end(),[&](int a,int b){return degree[a][v]>degree[b][v];});int memo[1<<N];fill(memo,memo+(1<<N),INT_MAX);int L=localDP(v,cs,0,Q,memo);best=max(best,L);}int dual=partnerDual(x,list,weights,rounds);best=max(best,dual);cout<<"r="<<r<<" c="<<x.c<<" size="<<sizes[r]<<" U="<<xe.u<<" simple="<<simple<<" dual="<<dual<<" best="<<best<<endl;bestByColor[x.c]=min(bestByColor[x.c],best);
 }
 if(only<0&&stop<0){if(same)bestByColor[8]=bestByColor[7];cout<<"global "<<bestByColor[0]<<" "<<bestByColor[7]<<" "<<bestByColor[8]<<" scaled="<<48*P+7*bestByColor[0]+bestByColor[7]+bestByColor[8]<<endl;}
}
