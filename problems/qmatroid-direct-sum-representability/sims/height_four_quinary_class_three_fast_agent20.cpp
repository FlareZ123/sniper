#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <random>
#include <string>
#include <vector>
using namespace std;
using Bits=unsigned __int128;
using u16=uint16_t;
constexpr int q=5,Q=125,Q2=Q*Q,K=Q2*Q,M=(K-1)/4,C=(M-1)/30,N=78125,P=(N-1)/4;
constexpr Bits ALL=(Bits(1)<<125)-1;
int ad[Q][Q],mu[Q][Q],ne[Q],iv[Q],p5[Q],p25[Q],tr[Q],rr[3],ss[3];
int addE(int a,int b){int r=0,d=1;for(int i=0;i<3;i++,d*=5){r+=((a%5+b%5)%5)*d;a/=5;b/=5;}return r;}
int mulE(int a,int b){int x[3],y[3],c[5]={};for(int i=0;i<3;i++){x[i]=a%5;a/=5;y[i]=b%5;b/=5;}for(int i=0;i<3;i++)for(int j=0;j<3;j++)c[i+j]+=x[i]*y[j];for(int i=4;i>=3;i--){c[i-1]-=c[i];c[i-3]-=c[i];}int r=0,d=1;for(int i=0;i<3;i++,d*=5)r+=((c[i]%5+5)%5)*d;return r;}
int powE(int x,int n){int r=1;while(n){if(n&1)r=mu[r][x];x=mu[x][x];n>>=1;}return r;}
inline int addK(int a,int b){return ad[a%Q][b%Q]+Q*ad[a/Q%Q][b/Q%Q]+Q2*ad[a/Q2][b/Q2];}
inline int scK(int a,int x){return mu[a%Q][x]+Q*mu[a/Q%Q][x]+Q2*mu[a/Q2][x];}
int mulK(int a,int b){int x[3]={a%Q,a/Q%Q,a/Q2},y[3]={b%Q,b/Q%Q,b/Q2},c[5]={};for(int i=0;i<3;i++)for(int j=0;j<3;j++)c[i+j]=ad[c[i+j]][mu[x[i]][y[j]]];for(int i=0;i<3;i++)c[i]=ad[c[i]][ad[mu[c[3]][rr[i]]][mu[c[4]][ss[i]]]];return c[0]+Q*c[1]+Q2*c[2];}
int powK(int a,int n){int r=1;while(n){if(n&1)r=mulK(r,a);a=mulK(a,a);n>>=1;}return r;}
int logs[K],exps[M],frobs[K];u16 orb[M];vector<int> reps,H;int h0;
inline int diff(int a,int b){int d=a-b;return d<0?d+M:d;}
inline u16 cl(int a,int b){return orb[diff(a,b)];}
int pop(Bits x){return __builtin_popcountll((uint64_t)x)+__builtin_popcountll((uint64_t)(x>>64));}
void initfield(){
 for(int a=0;a<Q;a++)for(int b=0;b<Q;b++){ad[a][b]=addE(a,b);mu[a][b]=mulE(a,b);}for(int a=0;a<Q;a++){ne[a]=mu[a][4];p5[a]=powE(a,5);p25[a]=powE(a,25);if(a){iv[a]=powE(a,123);assert(mu[a][iv[a]]==1);}tr[a]=ad[a][ad[p5[a]][p25[a]]];assert(tr[a]<5);if(!tr[a])H.push_back(a);if(tr[a]==1)h0=a;}
 assert(H.size()==25);for(int x=1;x<Q;x++){bool ok=true;for(int s=2;s<5;s++)if(mu[s][x]<x)ok=false;if(ok)reps.push_back(x);}assert(reps.size()==31&&reps[0]==1);
 // Both cubics are root-free, hence irreducible.
 for(int x=0;x<5;x++)assert((x*x*x+x*x+1)%5);
 rr[0]=1;rr[1]=7;rr[2]=0;ss[0]=0;ss[1]=1;ss[2]=7;
 for(int x=0;x<Q;x++)assert(ad[mu[mu[x][x]][x]][ne[ad[1][mu[7][x]]]]!=0);
 int g=Q;for(;g<K;g++){if(powK(g,M/19)<5||powK(g,M/31)<5||powK(g,M/829)<5)continue;break;}assert(g<K);fill(logs,logs+K,-1);int x=1;
 for(int i=0;i<M;i++){exps[i]=x;for(int s=1;s<5;s++){int a=scK(x,s);assert(a&&logs[a]==-1);logs[a]=i;}x=mulK(x,g);}assert(x>0&&x<5);for(int a=1;a<K;a++)assert(logs[a]>=0);
 // Projective scalar classes of 2-spaces. 0 reserved for equal projective points.
 int count=0;for(int i=1;i<M;i++)if(!orb[i]){int r=exps[i],pts[6]={0};for(int a=0;a<5;a++)pts[a+1]=logs[addK(r,a)];++count;int n=0;for(int a:pts)for(int b:pts)if(a!=b){int d=diff(a,b);assert(!orb[d]);orb[d]=count;++n;}assert(n==30);}assert(count==C);for(int i=1;i<M;i++)assert(orb[i]);
 for(int x=Q;x<K;x++)frobs[x]=powK(x,5);
 cout<<"field and "<<C<<" two-space classes; g="<<g<<endl;
}
inline int addq(int a,int b){return ad[a/5%Q][b/5%Q]*5+ad[a/(5*Q)][b/(5*Q)]*5*Q+(a%5+b%5)%5;}
inline int scq(int a,int s){return mu[a/5%Q][s]*5+mu[a/(5*Q)][s]*5*Q+(a%5)*s%5;}
inline int elem(int a){return mu[h0][a%5]+(a/5%Q)*Q+(a/(5*Q))*Q2;}
int normq[N];u16 pid[N];int raw[P];int lifts[P][25];u16 hp[P][30];uint8_t nhp[P];Bits good[P],masks[C+1];
struct Rec {u16 a,b,c,d,e,f;};
vector<Rec> us;
void initquot(){
 for(int a=1;a<N;a++){int v=a;while(v%5==0)v/=5;normq[a]=scq(a,iv[v%5]);}
 vector<int> hpts;for(int h:H)if(h)hpts.push_back(logs[h]);sort(hpts.begin(),hpts.end());hpts.erase(unique(hpts.begin(),hpts.end()),hpts.end());assert(hpts.size()==6);int cnt=0;
 for(int a=1;a<N;a++)if(normq[a]==a){pid[a]=cnt;raw[cnt]=a;int i=0;for(int h:H)lifts[cnt][i++]=logs[addK(elem(a),h)];vector<u16> t;for(int u:lifts[cnt])for(int v:hpts)t.push_back(cl(u,v));sort(t.begin(),t.end());t.erase(unique(t.begin(),t.end()),t.end());assert(t.size()<=30);nhp[cnt]=t.size();copy(t.begin(),t.end(),hp[cnt]);++cnt;}assert(cnt==P);
 for(int a=1;a<N;a++)pid[a]=pid[normq[a]];
 // Quotient two-spaces by RREF, independently reject E-dependent quotient projections.
 us.reserve(12613125);int pw[7]={1,5,25,125,625,3125,15625};
 for(int i=0;i<7;i++)for(int j=i+1;j<7;j++){vector<int> as{pw[i]},bs{pw[j]};for(int k=i+1;k<7;k++)if(k!=j){int sz=as.size();for(int s=1;s<5;s++)for(int n=0;n<sz;n++)as.push_back(as[n]+s*pw[k]);}for(int k=j+1;k<7;k++){int sz=bs.size();for(int s=1;s<5;s++)for(int n=0;n<sz;n++)bs.push_back(bs[n]+s*pw[k]);}for(int a:as)for(int b:bs){int x=a/5%Q,y=a/(5*Q),z=b/5%Q,w=b/(5*Q);if(mu[x][w]==mu[y][z])continue;us.push_back({pid[a],pid[b],pid[addq(a,b)],pid[addq(a,scq(b,2))],pid[addq(a,scq(b,3))],pid[addq(a,scq(b,4))]});}}
 assert(us.size()==12613125);cout<<"quotient points="<<P<<" U="<<us.size()<<endl;
}
int corepts[31],outer[Q];
// For each core projective point h (x in reps), choose one representative
// per coset E/Fx of the 25 possible lifted 2-space generators.
int xcos[31][25];
void initcos(){for(int i=0;i<31;i++){int x=reps[i],j=0;bool seen[Q]={};for(int a=0;a<Q;a++)if(!seen[a]){xcos[i][j++]=a;for(int s=0;s<5;s++)seen[ad[a][mu[s][x]]]=true;}assert(j==25);}}
void fillmasks(int theta){
 fill(masks,masks+C+1,Bits(0));int th[Q],b[Q],th2=mulK(theta,theta);for(int x=0;x<Q;x++){th[x]=scK(theta,x);b[x]=addK(p5[x],th[x]);}
 // Every 2-space within B3 meets two projective basis points;
 // exhaustive ordered pairs produce 31 distinct scalar class IDs or fewer.
 for(int i=0;i<31;i++)corepts[i]=logs[b[reps[i]]];for(int i=0;i<31;i++)for(int j=0;j<i;j++)masks[cl(corepts[i],corepts[j])]=ALL;
 for(int k=0;k<Q;k++){Bits bit=Bits(1)<<k;int w=addK(th2,k);for(int x=0;x<Q;x++)outer[x]=logs[addK(b[x],w)];for(int i=0;i<31;i++)for(int x:xcos[i])masks[cl(corepts[i],outer[x])]|=bit;}
 masks[0]=ALL;
}
// Slow independent full-ratio-mask cross-check at any selected theta.
void crosscheck(int theta){
 fillmasks(theta);vector<Bits> full(M);int th2=mulK(theta,theta);vector<int> pts;
 for(int k=0;k<Q;k++){pts.clear();for(int x:reps)pts.push_back(logs[addK(p5[x],scK(theta,x))]);for(int x=0;x<Q;x++)pts.push_back(logs[addK(addK(p5[x],k),addK(scK(theta,x),th2))]);assert(pts.size()==156);Bits bit=Bits(1)<<k;for(int x:pts)for(int y:pts)if(x!=y)full[diff(x,y)]|=bit;}
 full[0]=ALL;for(int i=0;i<M;i++)assert(full[i]==masks[orb[i]]);
 vector<int> hpts;for(int h:H)if(h)hpts.push_back(logs[h]);sort(hpts.begin(),hpts.end());hpts.erase(unique(hpts.begin(),hpts.end()),hpts.end());assert(hpts.size()==6);
 for(int i=0;i<P;i++){Bits x=ALL,y=ALL;for(int j=0;j<nhp[i];j++)x&=~masks[hp[i][j]];for(int u:lifts[i])for(int v:hpts)y&=~full[diff(u,v)];assert(x==y);}
 cout<<"CROSSCHECK theta="<<theta<<" all "<<M<<" ratio masks and "<<P<<" quotient masks PASS"<<endl;
}
void direct(int theta,int k,int a,int b){vector<int> ap,bp,prod;int t2=mulK(theta,theta);for(int x:reps)bp.push_back(logs[addK(p5[x],scK(theta,x))]);for(int x=0;x<Q;x++)bp.push_back(logs[addK(addK(p5[x],k),addK(scK(theta,x),t2))]);for(int h:H)if(h)ap.push_back(logs[h]);sort(ap.begin(),ap.end());ap.erase(unique(ap.begin(),ap.end()),ap.end());for(int j=0;j<6;j++){int u=j==5?b:normq[addq(a,scq(b,j))];for(int h:H)ap.push_back(logs[addK(elem(u),h)]);}for(int x:ap)for(int y:bp){int z=x+y;if(z>=M)z-=M;prod.push_back(z);}sort(prod.begin(),prod.end());assert(prod.size()==24336&&adjacent_find(prod.begin(),prod.end())==prod.end());}
struct Result{long long goodpts=0,goodbits=0,pass6=0,pass6bits=0,witnesses=0,attempt=0;};
Result run(int theta){
 auto start=chrono::steady_clock::now();fillmasks(theta);Result r;
 for(int i=0;i<P;i++){Bits live=ALL;for(int j=0;j<nhp[i]&&live;j++)live&=~masks[hp[i][j]];good[i]=live;r.goodpts+=live!=0;r.goodbits+=pop(live);}
 for(const auto &u:us){Bits live=good[u.a]&good[u.b];if(!live)continue;live&=good[u.c];if(!live)continue;live&=good[u.d];if(!live)continue;live&=good[u.e];if(!live)continue;live&=good[u.f];if(!live)continue;r.pass6++;r.pass6bits+=pop(live);
 for(int x:lifts[u.a]){for(int y:lifts[u.b]){r.attempt++;live&=~masks[cl(x,y)];if(!live)break;}if(!live)break;}
 if(live){for(int k=0;k<Q;k++)if((live>>k)&1){direct(theta,k,raw[u.a],raw[u.b]);cout<<"WITNESS "<<theta<<" "<<k<<" "<<raw[u.a]<<" "<<raw[u.b]<<endl;r.witnesses++;}}}
 auto ms=chrono::duration_cast<chrono::milliseconds>(chrono::steady_clock::now()-start).count();cout<<"theta="<<theta<<" goodpts="<<r.goodpts<<" goodbits="<<r.goodbits<<" pass6="<<r.pass6<<" pass6bits="<<r.pass6bits<<" witnesses="<<r.witnesses<<" attempts="<<r.attempt<<" ms="<<ms<<endl;return r;
}
int main(int argc,char**argv){initfield();initquot();initcos();if(argc>=2&&string(argv[1])=="check"){for(int i=2;i<argc;i++)crosscheck(stoi(argv[i]));return 0;}if(argc>=2&&string(argv[1])=="theta"){for(int i=2;i<argc;i++)run(stoi(argv[i]));return 0;}
 vector<int> ts;vector<char> seen(K),excluded(K);for(int a=Q;a<2*Q;a++){int x=a;for(int j=0;j<9;j++){excluded[x]=1;x=frobs[x];}assert(x==a);}int skip=0;for(int a=Q;a<K;a++)if(!seen[a]){int x=a;for(int j=0;j<9;j++){assert(!seen[x]);seen[x]=1;x=frobs[x];}assert(x==a);if(excluded[a])skip++;else ts.push_back(a);}assert(ts.size()+skip==217000);cout<<"Frobenius reps="<<ts.size()<<" affine orbit skip="<<skip<<endl;int start=argc>1?stoi(argv[1]):0,num=argc>2?stoi(argv[2]):1;assert(start>=0&&num>=0&&start+num<=(int)ts.size());Result tot;for(int i=start;i<start+num;i++){auto r=run(ts[i]);tot.goodpts+=r.goodpts;tot.goodbits+=r.goodbits;tot.pass6+=r.pass6;tot.pass6bits+=r.pass6bits;tot.witnesses+=r.witnesses;tot.attempt+=r.attempt;}cout<<"TOTAL start="<<start<<" count="<<num<<" U="<<num*12613125LL<<" goodpts="<<tot.goodpts<<" goodbits="<<tot.goodbits<<" pass6="<<tot.pass6<<" pass6bits="<<tot.pass6bits<<" attempts="<<tot.attempt<<" witnesses="<<tot.witnesses<<endl;}
