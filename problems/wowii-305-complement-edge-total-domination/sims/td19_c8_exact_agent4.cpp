// Exhaustive search: order 19, min-degree 5, a triangle-free edge
// with endpoints of degrees 5 and 6. Standard C++20, exact bit masks.
#include <algorithm>
#include <array>
#include <bit>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
using U=uint32_t;using L=uint64_t;using Q=__uint128_t;
constexpr int n=19,C=8,A=4,B=5,G=A+B,first=2+G,all=(1<<C)-1,ALL=(1<<n)-1;
int pc(U x){return popcount(x);}int pc(L x){return popcount(x);}int qpc(Q x){return pc(L(x))+pc(L(x>>64));}int low(U x){return countr_zero(x);}int low(L x){return countr_zero(x);}int qlow(Q x){return L(x)?low(L(x)):64+low(L(x>>64));}Q qb(int j){return Q(1)<<j;}
int ix[C][C],D[C],rem[C],H[C];L EB[n][n];vector<U> ss; vector<int> masks;int mid[1<<C];Q contain[1<<C];U pbits[1<<C];Q allm;
vector<pair<U,array<int,C>>> graphs; vector<array<int,C>> aut;
L cases=0,agroups=0,bnodes=0,bgroups=0,completed=0,finishnodes=0,basebad=0;bool solved=false;
int shard=0,shards=1;int fromid=0,toid=1000000;auto st=chrono::steady_clock::now();
struct Deg{L m;int need;};struct Cap{vector<L> ms;int cap;};
struct Solver{vector<Deg> deg;vector<vector<L>> pos,neg;vector<Cap> caps;L nodes=0,sol=0;
 bool solve(L P,L A){nodes++;while(true){L oldP=P,oldA=A;bool alldone=1;
  for(auto [m,k]:deg){int got=pc(m&P),left=pc(m&~(P|A));if(got>=k)continue;alldone=0;if(got+left<k)return 0;if(got+left==k)P|=m&~A;}
  for(const auto&v:pos){bool yes=0;L must=~L(0);int options=0;for(L m:v){if(!(m&~P)){yes=1;break;}if(!(m&A)){must&=m;options++;}}if(yes)continue;alldone=0;if(!options)return 0;P|=must;}
  for(const auto&v:neg){int options=0;L mlast=0;bool yes=0;for(L m:v){if(!(m&~A)){yes=1;break;}if(!(m&P)){options++;mlast=m;}}if(yes)continue;if(!options)return 0;if(options==1)A|=mlast;}
  for(const auto&c:caps){int hits=0;L rest=0;for(L m:c.ms){if(m&P)hits++;else rest|=m;}if(hits>c.cap)return 0;if(hits==c.cap)A|=rest;}
  if(P&A)return 0;if(alldone){sol=P;return 1;}if(oldP==P&&oldA==A)break;
 }
 L opt=0;int best=10000;
 for(auto [m,k]:deg){int got=pc(m&P);if(got>=k)continue;L left=m&~(P|A);int z=pc(left)-(k-got)+1;if(z<best){best=z;opt=left;}}
 for(const auto&v:pos){bool yes=0;int z=0;L opts=0;for(L m:v){if(!(m&~P)){yes=1;break;}if(!(m&A)){z++;opts|=m&~P;}}if(!yes&&z<best){best=z;opt=opts;}}
 if(!opt)return 0;int bestscore=-1;L bit=0;for(L z=opt;z;z&=z-1){L b=z&-z;int score=0;for(auto [m,k]:deg)if((m&b)&&pc(m&P)<k)score+=2;for(const auto&v:pos){bool yes=0;int hits=0;for(L m:v){if(!(m&~P)){yes=1;break;}if(!(m&A)&&(m&b))hits++;}if(!yes)score+=hits;}if(score>bestscore){bestscore=score;bit=b;}}
 return solve(P|bit,A)||solve(P,A|bit);
 }
};
void minimal(vector<L>&v){sort(v.begin(),v.end(),[](L a,L b){int x=pc(a),y=pc(b);return x!=y?x<y:a<b;});vector<L>w;for(L m:v){bool red=0;for(L z:w)if((m&z)==z){red=1;break;}if(!red)w.push_back(m);}sort(w.begin(),w.end());v.swap(w);}
int ag[A],bg[B];
void finish(){bgroups++;U N[n]{};auto edge=[&](int a,int b){N[a]|=1u<<b;N[b]|=1u<<a;};edge(0,1);for(int z=0;z<A;z++){edge(0,2+z);for(int x=0;x<C;x++)if(ag[z]>>x&1)edge(2+z,first+x);}for(int z=0;z<B;z++){edge(1,2+A+z);for(int x=0;x<C;x++)if(bg[z]>>x&1)edge(2+A+z,first+x);}for(int a=0;a<C;a++)for(int b=a+1;b<C;b++)if(H[a]>>b&1)edge(first+a,first+b);
 vector<int> F={0,1};for(int x=first;x<n;x++)F.push_back(x);int K=F.size();
 for(int x=first;x<n;x++)if(pc(N[x])<5||pc(N[x])>8)return;
 for(int a=0;a<K;a++)for(int b=a+1;b<K;b++)if(pc(N[F[a]]|N[F[b]])>11)return;
 for(int a=0;a<K;a++)for(int b=a+1;b<K;b++)for(int c=b+1;c<K;c++)if(pc(N[F[a]]|N[F[b]]|N[F[c]])>14)return;
 for(int a=0;a<K;a++)for(int b=a+1;b<K;b++)for(int c=b+1;c<K;c++)for(int d=c+1;d<K;d++){
  U R=ALL^(N[F[a]]|N[F[b]]|N[F[c]]|N[F[d]]);if(pc(R)<2)return;
  if(pc(R)==2){int x=low(R),y=low(R&(R-1));if((N[x]&N[y])||((x<2||x>=first||y<2||y>=first)&&!(N[x]>>y&1)))return;}
  for(int x=0;x<n;x++)if((N[x]&R)==R)return;
 }
 // A degree-five fixed vertex must have a triangle-free adjacent partner of degree at most six.
 for(int x=first;x<n;x++)if(pc(N[x])==5){bool partner=false;for(int y=2;y<n;y++)if((N[x]>>y&1)&&!(N[x]&N[y])&&(y<first||pc(N[y])<=6)){partner=true;break;}if(!partner)return;}
 completed++;
 Solver s;for(int a=2;a<first;a++){L m=0;for(int b=2;b<first;b++)m|=EB[a][b];s.deg.push_back({m,max(0,5-pc(N[a]))});vector<L> ms;for(int b=2;b<first;b++)if(EB[a][b])ms.push_back(EB[a][b]);s.caps.push_back({move(ms),8-pc(N[a])});}
 for(int a=0;a<n;a++)for(int b=a+1;b<n;b++){
  if(!(N[a]>>b&1)&&!(N[a]&N[b])){vector<L> opts;if(EB[a][b])opts.push_back(EB[a][b]);for(int x=0;x<n;x++)if(x!=a&&x!=b){bool fa=N[a]>>x&1,fb=N[b]>>x&1;L ea=EB[a][x],eb=EB[b][x];if((fa||ea)&&(fb||eb)){L m=(fa?0:ea)|(fb?0:eb);opts.push_back(m);}}if(opts.empty()){basebad++;return;}minimal(opts);if(opts.front())s.pos.push_back(move(opts));}
  U cov=N[a]|N[b];int cap=11-pc(cov);if(cap<0){basebad++;return;}vector<L> ms;for(int x=2;x<first;x++)if(!(cov>>x&1)){L m=EB[a][x]|EB[b][x];if(m)ms.push_back(m);}if(cap<(int)ms.size())s.caps.push_back({move(ms),cap});
 }
 U abmask=((1u<<G)-1)<<2;
 for(U S:ss){U cov=0;for(U z=S;z;z&=z-1)cov|=N[low(z)];U R=ALL^cov;if(R&~abmask)continue;if(!R){basebad++;return;}vector<L> ms;bool impossible=0;for(U z=R;z;z&=z-1){int a=low(z);L m=0;for(U y=S&abmask;y;y&=y-1)m|=EB[a][low(y)];if(!m){impossible=1;break;}ms.push_back(m);}if(impossible)continue;minimal(ms);s.neg.push_back(move(ms));}
 sort(s.neg.begin(),s.neg.end());s.neg.erase(unique(s.neg.begin(),s.neg.end()),s.neg.end());sort(s.pos.begin(),s.pos.end());s.pos.erase(unique(s.pos.begin(),s.pos.end()),s.pos.end());bool yes=s.solve(0,0);finishnodes+=s.nodes;if(yes){for(int a=2;a<first;a++)for(int b=a+1;b<first;b++)if(s.sol&EB[a][b])edge(a,b);for(int a=0;a<n;a++){if(pc(N[a])<5||pc(N[a])>8)abort();for(int b=a+1;b<n;b++)if(!(N[a]>>b&1)&&!(N[a]&N[b]))abort();}for(U S:ss){U cov=0;for(U z=S;z;z&=z-1)cov|=N[low(z)];if(cov==ALL)abort();}cout<<"WITNESS:";for(U x:N)cout<<' '<<x;cout<<endl;solved=true;exit(0);}
}
// All C nonedges must be covered by some common neighborhood. If a pair of
// neighborhood masks covers C minus two nonadjacent points, it is impossible.
Q comp0[1<<C],comp[1<<C];Q valid0;U missing;int adeg[C],lo[C],hi[C],bdeg[C];
struct Bound{int subset,cap;};vector<Bound> bounds;int capleft[1<<C];
void bsearch(Q avail,int k,U needp,int needcount){bnodes++;int left=B-k;if(left==0){if(!needp&&!needcount)finish();return;}if(!avail)return;
 // Select the most constrained uncovered pair or deficit vertex. Branch on
 // the smallest selected mask meeting that feature; smaller masks not
 // meeting the feature remain available. This covers multisets exactly once.
 Q choices=avail;int minchoices=qpc(avail)+1;bool required=false;int maxneed=0;
 for(int x=0;x<C;x++){int need=lo[x]-bdeg[x];if(need>0){if(need>left)return;Q c=avail&contain[1<<x];int z=qpc(c);if(!z)return;if(z<minchoices){minchoices=z;choices=c;required=true;}maxneed+=need;}}
 if(maxneed>3*left)return;
 int maxpairs=0;if(pc(needp)>3*left)return;
 U np=needp;while(np){int j=low(np);np&=np-1;int p=-1;for(int x=0;x<C&&p<0;x++)for(int y=x+1;y<C;y++)if(ix[x][y]==j){p=(1<<x)|(1<<y);break;}Q c=avail&contain[p];int z=qpc(c);if(!z)return;if(z<minchoices){minchoices=z;choices=c;required=true;}}
 Q remaining=avail;
 while(choices){int j=qlow(choices);Q bit=qb(j);choices^=bit;int m=masks[j];bg[k]=m;
  Q next=remaining&comp[m];for(int i=0;i<k;i++)next&=~contain[all^(m|bg[i])];
  bool ok=true;int nn=needcount;
  for(int x=0;x<C;x++)if(m>>x&1){if(bdeg[x]<lo[x])nn--;bdeg[x]++;if(bdeg[x]>hi[x])ok=false;if(bdeg[x]==hi[x])next&=~contain[1<<x];}
  // Fixed-vertex union constraints after adding this B vertex.
  for(auto [s,c]:bounds)if(m&s){if(--capleft[s]<0)ok=false;if(capleft[s]==0){Q forbid=0;for(U a=s;a;a&=a-1)forbid|=contain[1<<low(a)];next&=~forbid;}}
  if(ok)bsearch(next,k+1,needp&~pbits[m],nn);
  for(auto [s,c]:bounds)if(m&s)capleft[s]++;
  for(int x=0;x<C;x++)if(m>>x&1)bdeg[x]--;
  remaining^=bit;
 }
}
int permask(int m,const array<int,C>&p){int z=0;for(int i=0;i<C;i++)if(m>>i&1)z|=1<<p[i];return z;}
bool canonicalA(){array<int,A> old;copy(ag,ag+A,old.begin());for(auto &p:aut){array<int,A> b;for(int j=0;j<A;j++)b[j]=permask(ag[j],p);sort(b.begin(),b.end());if(b<old)return false;}return true;}
void prepareB(){
 if(!canonicalA())return;
 U seenp=0;fill(adeg,adeg+C,0);for(int m:ag){seenp|=pbits[m];for(int x=0;x<C;x++)adeg[x]+=m>>x&1;}
 int need=0;for(int x=0;x<C;x++){int d=pc((U)H[x]);if(d+adeg[x]>5)return;lo[x]=max(1,5-d-adeg[x]);hi[x]=min(6-d,8-d-adeg[x]);if(lo[x]>hi[x]||lo[x]>B)return;need+=lo[x];}if(need>3*B)return;
 U np=missing&~seenp;if(pc(np)>3*B)return;
 Q avail=valid0;for(int m:ag)avail&=comp0[m];for(int i=0;i<A;i++)for(int j=i+1;j<A;j++)avail&=~contain[all^(ag[i]|ag[j])];
 for(int m:masks){comp[m]=comp0[m];for(int a:ag)comp[m]&=~contain[all^(m|a)];}
 // Fixed C neighborhood union budgets, also accounting for one root.
 bounds.clear();for(int S=1;S<=all;S++){int z=pc((U)S);if(z<2||z>3)continue;int hu=0,au=0;for(int x=0;x<C;x++)if(S>>x&1)hu|=H[x];for(int a:ag)au+=bool(a&S);int h=pc((U)hu);int cap=(z==2?11:14)-h-au; // S itself
 if(z==2){ // S plus u=0 covers root's five neighbors already.
  cap=min(cap,9-h);if(h+au>8)return; // S plus v=1, degree six
 }else{cap=min(cap,12-h);if(h+au>11)return;} // S+root, four-set union cap 17
 if(cap<0)return;if(cap<B){bounds.push_back({S,cap});capleft[S]=cap;if(!cap)for(U a=S;a;a&=a-1)avail&=~contain[1<<low(a)];}}
 for(int x=0;x<C;x++)if(!hi[x])avail&=~contain[1<<x];
 agroups++;fill(bdeg,bdeg+C,0);bsearch(avail,0,np,need);
}
void asearch(Q avail,int k,int cov){if(k==A){if(cov==all)prepareB();return;}if(qpc(avail)<A-k||pc((U)(all^cov))>3*(A-k))return;while(avail){int j=qlow(avail);avail^=qb(j);int m=masks[j];if(!m)continue;ag[k]=m;Q next=avail&comp0[m];for(int i=0;i<k;i++)next&=~contain[all^(m|ag[i])];asearch(next,k+1,cov|m);}}
void eval(int id){
 // Rebuild H, list its automorphisms for symmetry reduction of A.
 auto [em,ds]=graphs[id];copy(ds.begin(),ds.end(),D);fill(H,H+C,0);for(int a=0;a<C;a++)for(int b=a+1;b<C;b++)if(em>>ix[a][b]&1){H[a]|=1<<b;H[b]|=1<<a;}
 aut.clear();array<int,C> p; iota(p.begin(),p.end(),0);do{bool ok=true;for(int i=0;i<C;i++)if(D[p[i]]!=D[i]){ok=false;break;}if(!ok)continue;U z=0;for(int i=0;i<C;i++)for(int j=i+1;j<C;j++)if(H[i]>>j&1)z|=1u<<ix[p[i]][p[j]];if(z==em)aut.push_back(p);}while(next_permutation(p.begin(),p.end()));
 missing=0;for(int x=0;x<C;x++)for(int y=x+1;y<C;y++)if(!(H[x]>>y&1)&&!(H[x]&H[y]))missing|=1u<<ix[x][y];
 auto pairok=[&](int m,int a){int r=all^(m|a);if(pc((U)r)>2)return true;if(pc((U)r)<2)return false;int x=low((U)r),y=low(U(r&(r-1)));return (H[x]>>y&1)&&!(H[x]&H[y]);};
 for(int x=0;x<C;x++)for(int y=x+1;y<C;y++)if(!pairok(H[x],H[y]))return;
 for(int x=0;x<C;x++)for(int y=x+1;y<C;y++)for(int z=y+1;z<C;z++)if((H[x]|H[y]|H[z])==all)return;
 valid0=0;for(int j=0;j<(int)masks.size();j++){int m=masks[j];bool ok=true;for(int x=0;x<C;x++)if(!pairok(m,H[x]))ok=false;for(int x=0;x<C;x++)for(int y=x+1;y<C;y++)if((m|H[x]|H[y])==all)ok=false;if(ok)valid0|=qb(j);}
 for(int m:masks){Q a=0;for(int j=0;j<(int)masks.size();j++)if(pairok(m,masks[j]))a|=qb(j);for(int x=0;x<C;x++)a&=~contain[all^(m|H[x])];comp0[m]=a;}
 cases++;auto before=array<L,6>{agroups,bnodes,bgroups,completed,finishnodes,basebad};asearch(valid0,0,0);
 cerr<<"id "<<id<<" H "<<em<<" aut "<<aut.size()<<" masks "<<qpc(valid0)<<" groups "<<agroups-before[0]<<" bnodes "<<bnodes-before[1]<<" patterns "<<bgroups-before[2]<<" completions "<<completed-before[3]<<" solver "<<finishnodes-before[4]<<" bad "<<basebad-before[5]<<" time "<<chrono::duration<double>(chrono::steady_clock::now()-st).count()<<'\n';
}
void record(U em){array<int,C> p; iota(p.begin(),p.end(),0);do{bool ok=true;for(int i=0;i<C;i++)if(D[p[i]]!=D[i]){ok=false;break;}if(!ok)continue;U z=0;for(int i=0;i<C;i++)for(int j=i+1;j<C;j++)if(H[i]>>j&1)z|=1u<<ix[p[i]][p[j]];if(z<em)return;}while(next_permutation(p.begin(),p.end()));array<int,C> d;copy(D,D+C,d.begin());graphs.emplace_back(em,d);}
void gen(int i,U mask){while(i<C&&rem[i]==0)i++;if(i==C){record(mask);return;}int cand=0;for(int j=i+1;j<C;j++)if(rem[j]>0)cand|=1<<j;int d=rem[i];if(pc((U)cand)<d)return;rem[i]=0;for(int sub=cand;sub;sub=(sub-1)&cand)if(pc((U)sub)==d){U nm=mask;for(int j=i+1;j<C;j++)if(sub>>j&1){rem[j]--;H[i]|=1<<j;H[j]|=1<<i;nm|=1u<<ix[i][j];}gen(i+1,nm);for(int j=i+1;j<C;j++)if(sub>>j&1){rem[j]++;H[i]^=1<<j;H[j]^=1<<i;}}rem[i]=d;}
void seq(int i,int last,int sum){if(i==C){if(sum<13||sum%2)return;copy(D,D+C,rem);gen(0,0);return;}for(int d=last;d>=0;d--){D[i]=d;seq(i+1,d,sum+d);}}
int main(int argc,char**argv){if(argc>1)shard=atoi(argv[1]);if(argc>2)shards=atoi(argv[2]);if(argc>3)fromid=atoi(argv[3]);if(argc>4)toid=atoi(argv[4]);int j=0;for(int i=0;i<C;i++)for(int k=i+1;k<C;k++)ix[i][k]=ix[k][i]=j++;j=0;for(int a=2;a<first;a++)for(int b=a+1;b<first;b++)EB[a][b]=EB[b][a]=1ull<<j++;for(U s=0;s<=ALL;s++)if(pc(s)==5)ss.push_back(s);fill(mid,mid+(1<<C),-1);for(int m=0;m<=all;m++)if(pc((U)m)<=3){mid[m]=masks.size();masks.push_back(m);}allm=qb(masks.size())-1;for(int j=0;j<(int)masks.size();j++){int m=masks[j];for(int sub=m;;sub=(sub-1)&m){contain[sub]|=qb(j);if(!sub)break;}}for(int m=0;m<=all;m++)for(int a=0;a<C;a++)for(int b=a+1;b<C;b++)if((m>>a&1)&&(m>>b&1))pbits[m]|=1u<<ix[a][b];seq(0,3,0);sort(graphs.begin(),graphs.end());cerr<<"canonical H "<<graphs.size()<<" shard "<<shard<<'/'<<shards<<'\n';for(int i=0;i<(int)graphs.size();i++)if(i%shards==shard&&fromid<=i&&i<toid)eval(i);cout<<"DONE shard "<<shard<<'/'<<shards<<" range "<<fromid<<' '<<toid<<" cases "<<cases<<" agroups "<<agroups<<" bnodes "<<bnodes<<" bgroups "<<bgroups<<" completed "<<completed<<" solvernodes "<<finishnodes<<" basebad "<<basebad<<endl;}
