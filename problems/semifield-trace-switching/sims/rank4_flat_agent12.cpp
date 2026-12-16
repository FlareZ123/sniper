// Exhaustive unsigned Kloosterman-row certificate for binary degree 11.
// Compile: g++ -O3 -std=c++17 rank4_flat_agent12.cpp -o rank4_flat
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <string>
#include <unordered_set>
#include <vector>
using namespace std;
constexpr int Q=2048,N=Q-1,M=16;
int targetWeight=489,TARGET=16*(N-2*489),tL=1004,tA=1070;
int P[N],L[Q],Tr[Q],Kl[Q],W[Q],Wexp[2*N],Sq[Q];
int mul(int a,int b){return a&&b?P[(L[a]+L[b])%N]:0;}
void init(){P[0]=1;for(int i=1;i<N;i++){int x=P[i-1]<<1;P[i]=x^(x&Q?0x805:0);}fill(L,L+Q,-1);for(int i=0;i<N;i++){assert(P[i]>0&&P[i]<Q&&L[P[i]]==-1);L[P[i]]=i;}assert(((P[N-1]<<1)^((P[N-1]<<1)&Q?0x805:0))==1);
assert(mul(P[N-1],2)==1);
for(int x=1;x<Q;x++){int s=x,y=x;for(int j=1;j<11;j++){y=mul(y,y);s^=y;}assert(s==0||s==1);Tr[x]=s;Sq[x]=mul(x,x);}
for(int z=0;z<Q;z++){int s=0;for(int x=1;x<Q;x++){int y=z?P[(L[z]-L[x]+N)%N]:0;s+=1-2*Tr[x^y];}Kl[z]=s;W[z]=abs(s);assert((s&3)==3);}
assert(Kl[0]==-1);for(int z=0;z<Q;z++)assert(Kl[z]==Kl[Sq[z]]);for(int i=0;i<2*N;i++)Wexp[i]=W[P[i%N]];
}
struct Stats {uint64_t dirs=0,allDirs=0,high[2]={},unique[2]={},bad[2]={};int maxrow[2]={},maxbound[2]={};} stat;
unordered_set<string> seen[2];
// Scaling orbit key: cyclic necklace of positive exponent gaps. Zero is fixed by scaling.
string key(const vector<int>& x){vector<int> e;for(int a:x)if(a)e.push_back(L[a]);sort(e.begin(),e.end());vector<int> d;for(int i=0;i<(int)e.size();i++)d.push_back((e[(i+1)%e.size()]-e[i]+N)%N);int n=d.size(),k=0;for(int i=1;i<n;i++){for(int j=0;j<n;j++){int a=d[(i+j)%n],b=d[(k+j)%n];if(a<b){k=i;break;}if(a>b)break;}}string s;for(int j=0;j<n;j++){int a=d[(k+j)%n];s.push_back(a&255);s.push_back(a>>8);}return s;}
void check(int a,int b,const array<int,4>& rs,int type){ // type 0 linear, 1 affine nonzero
 vector<int> x;int sum=0;for(int r:rs)for(int u:{0,a,b,a^b}){int z=r^u;x.push_back(z);sum+=W[z];}assert(x.size()==16);sort(x.begin(),x.end());assert(adjacent_find(x.begin(),x.end())==x.end());assert((x[0]!=0)==bool(type));assert(sum>=(type?tA:tL));stat.high[type]++;stat.maxrow[type]=max(stat.maxrow[type],sum);string s=key(x);if(!seen[type].insert(s).second)return;stat.unique[type]++;
 vector<int> es;for(int z:x)if(z)es.push_back(L[z]);int rows[N];for(int t=0;t<N;t++){int v=type?0:1;for(int e:es)v+=Wexp[t+e];rows[t]=v;}int cnt=type?16:15;nth_element(rows,rows+cnt,rows+N,greater<int>());int ub=accumulate(rows,rows+cnt,type?0:2062);stat.maxbound[type]=max(stat.maxbound[type],ub);if(ub>=TARGET){stat.bad[type]++;if(stat.bad[type]<=10){cerr<<"BAD type="<<type<<" bound="<<ub<<" row="<<sum<<" flat=";for(int z:x)cerr<<z<<",";cerr<<"\n";}}
}
bool canonical(int a,int b,int c){int x=a,y=b,z=c;for(int k=1;k<11;k++){x=Sq[x];y=Sq[y];z=Sq[z];array<int,3>t={x,y,z};sort(t.begin(),t.end());if(t<array<int,3>{a,b,c})return false;}return true;}
void dir(int a,int b){int c=a^b;int pa=31-__builtin_clz(a),pb=31-__builtin_clz(b);assert(pa<pb);int mask=(1<<pa)|(1<<pb);int s[Q]={},rank[Q];vector<int> reps;reps.reserve(512);for(int r=0;r<Q;r++)if(!(r&mask)){
 s[r]=W[r]+W[r^a]+W[r^b]+W[r^c];reps.push_back(r);}assert(reps.size()==512);sort(reps.begin(),reps.end(),[&](int x,int y){return s[x]>s[y]||(s[x]==s[y]&&x<y);});for(int i=0;i<512;i++)rank[reps[i]]=i;
 // Linear quotient planes: choose two greatest-scoring nonzero reps of each triple.
 int need=tL-s[0];for(int i=0;i<512;i++){int p=reps[i];if(3*s[p]<need)break;if(!p)continue;for(int j=i+1;j<512;j++){int q=reps[j];if(s[p]+2*s[q]<need)break;if(!q)continue;int r=p^q;assert(r&&!(r&mask));if(rank[r]<=j)continue;if(s[p]+s[q]+s[r]>=need)check(a,b,{0,p,q,r},0);}}
 // Affine quotient planes: choose the two greatest-scoring reps, then the
 // other pair with the same difference. Their sum is at least half the total.
 for(int i=0;i<512;i++){int p=reps[i];if(4*s[p]<tA)break;if(!p)continue;for(int j=i+1;j<512;j++){int q=reps[j];int pq=s[p]+s[q];if(2*pq<tA)break;if(!q)continue;int d=p^q,need2=tA-pq;for(int k=0;k<512;k++){int r=reps[k];if(2*s[r]<need2)break;if(!r||r==p||r==q)continue;int t=r^d;if(!t||rank[t]<=k)continue;if(s[r]+s[t]<need2)continue;
 array<int,4> rr={i,j,k,rank[t]};sort(rr.begin(),rr.end());if(rr[0]!=i||rr[1]!=j)continue;
 check(a,b,{p,q,r,t},1);
 }}}
}
int main(int argc,char**argv){if(argc>3)targetWeight=atoi(argv[3]); TARGET=M*(N-2*targetWeight); tL=2*((TARGET-2062+29)/30);tA=2*((TARGET+31)/32);assert(tL>0&&tA>0);init();int lo=argc>1?atoi(argv[1]):1,hi=argc>2?atoi(argv[2]):N;for(int a=lo;a<=hi;a++){for(int b=a+1;b<Q;b++){int c=a^b;if(c<=b)continue;stat.allDirs++;if(!canonical(a,b,c))continue;stat.dirs++;dir(a,b);}if(a%100==0)cerr<<"a="<<a<<" directions="<<stat.dirs<<" unique="<<stat.unique[0]<<","<<stat.unique[1]<<" bad="<<stat.bad[0]<<","<<stat.bad[1]<<"\n";}cerr<<"FINAL all="<<stat.allDirs<<" canonical="<<stat.dirs<<" target="<<TARGET<<"\n";for(int t=0;t<2;t++)cout<<"type="<<t<<" high="<<stat.high[t]<<" unique="<<stat.unique[t]<<" maxrow="<<stat.maxrow[t]<<" maxbound="<<stat.maxbound[t]<<" bad="<<stat.bad[t]<<"\n";}
