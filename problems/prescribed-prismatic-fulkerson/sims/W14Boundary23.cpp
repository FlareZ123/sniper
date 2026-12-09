// A99: exact 14-support boundary enumeration for Tait profiles (5,9,9).
// Both constituent classes must have non-Tait compressed prisms. The 5-class
// is necessarily the Petersen pair of 5-cycles; all 9-orders are supplied.
#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <numeric>
#include <set>
#include <vector>
#include <omp.h>
using namespace std;using U=uint32_t;using L=uint64_t;constexpr int N=14,K=7;constexpr U FULL=(1u<<N)-1;
using A=array<int,N>;using B9=array<int,9>;using Rec=array<int,N+2>;
struct Part{array<U,4> m;};
vector<Part>parts[128];array<array<uint8_t,1u<<N>,128>valid{};
int pc(U u){return __builtin_popcount(u);}int tz(U u){return __builtin_ctz(u);}
bool good(U m,U p){int prev=-1,first=-1,t=0;for(int i=0;i<N;i++){if(m>>i&1){if(prev==t)return false;if(first<0)first=t;prev=t;} t^=(i%2==0?1:(p>>(i/2)&1));}return first>=0&&first==prev;}
void prepare(){for(U p=0;p<128;p++)if(pc(p)%2==0){for(U m=1;m<=FULL;m++)if(pc(m)%2)valid[p][m]=good(m,p);Part a;auto rec=[&](auto&&self,U rem,int d)->void{if(d==3){if(valid[p][rem]){a.m[d]=rem;Part q=a;sort(q.m.begin(),q.m.end(),[](U x,U y){if(pc(x)!=pc(y))return pc(x)<pc(y);return x<y;});parts[p].push_back(q);}return;}U lo=rem&-rem;for(U s=rem;s;s=(s-1)&rem)if((s&lo)&&valid[p][s]&&pc(rem^s)>=3-d){a.m[d]=s;self(self,rem^s,d+1);}};rec(rec,FULL,0);sort(parts[p].begin(),parts[p].end(),[](const Part&a,const Part&b){auto score=[](const Part&q){int x=0;for(U s:q.m)x+=pc(s)*pc(s);return x;};int x=score(a),y=score(b);if(x!=y)return x>y;return a.m<b.m;});assert(parts[p].size()==11648);}}
U flag(const A&a,U mask){U f=0;for(int i=0;i<K;i++)if(((mask>>a[2*i+1])&1)==((mask>>a[(2*i+2)%N])&1))f|=1u<<i;assert(pc(f)%2==0);return f;}
// All matched-phase symmetries of red A-word, retaining label 0 in A.
U canonA(U m){U best=FULL;for(int d:{1,-1})for(int a=0;a<K;a++){int start=2*a+(d==-1);U q=0;for(int j=0;j<N;j++)if(m>>((start+d*j+N)%N)&1)q|=1u<<j;if(q&1)best=min(best,q);}assert(best!=FULL);return best;}
pair<A,U> transform(const A&o,U f,int st,int d){A x;U g=0;for(int j=0;j<N;j++)x[j]=o[(st+d*j+N)%N];for(int i=0;i<K;i++){int u=(st+d*(2*i+1)+N)%N,e=(d==1?u:(u+N-1)%N);assert(e%2==1);g|=((f>>(e/2))&1)<<i;}return {x,g};}
Rec canon(const A&R,U p,const A&B,U q){Rec best;best.fill(N+128);for(int swap=0;swap<2;swap++){const A& r=swap?B:R;const A& b=swap?R:B;U rp=swap?q:p,bq=swap?p:q;for(int d:{1,-1})for(int i=0;i<K;i++){auto[rr,pp]=transform(r,rp,2*i+(d==-1),d);int id[N];for(int j=0;j<N;j++)id[rr[j]]=j;int st=find(b.begin(),b.end(),rr[0])-b.begin();auto[bb,qq]=transform(b,bq,st,st%2?-1:1);Rec z;z[0]=pp;z[1]=qq;for(int j=0;j<N;j++)z[j+2]=id[bb[j]];best=min(best,z);}}return best;}
struct Test{U bits[N];uint16_t mapped[1u<<N];uint32_t stamp[1u<<N]{};uint32_t run=0;L calls=0;
 U map(U s){if(!s)return 0;if(stamp[s]==run)return mapped[s];U lo=s&-s;U q=map(s^lo)|bits[tz(lo)];mapped[s]=q;stamp[s]=run;return q;}
 bool four(U p,U q,const A&b){run++;for(int i=0;i<N;i++)bits[b[i]]=1u<<i;const auto&v=valid[q];for(auto&part:parts[p]){calls++;U rem=FULL;bool ok=true;for(int i=0;i<3;i++){U x=map(part.m[i]);if(!v[x]){ok=false;break;}rem^=x;}if(ok&&v[rem])return true;}return false;}
};
struct Count{L total=0,disconnected=0,yes=0,alternate=0,bad=0,tests=0;Count&operator+=(const Count&o){total+=o.total;disconnected+=o.disconnected;yes+=o.yes;alternate+=o.alternate;bad+=o.bad;tests+=o.tests;return *this;}};
int main(int argc,char**argv){assert(argc>=3);ifstream f(argv[1]);assert(f);vector<B9>bad9;B9 v;while(f>>v[0]){for(int j=1;j<9;j++)assert(bool(f>>v[j]));bad9.push_back(v);}assert(bad9.size()==972);prepare();A R;iota(R.begin(),R.end(),0);vector<U>red;vector<U>blue;for(U s=1;s<=FULL;s+=2)if(pc(s)==5){blue.push_back(s);if(canonA(s)==s)red.push_back(s);}cerr<<"red words "<<red.size()<<" blue positions "<<blue.size()<<"\n";int lo=atoi(argv[2]),hi=argc>=4?atoi(argv[3]):red.size();assert(lo>=0&&hi<=(int)red.size()&&lo<hi);set<Rec>allbad;Count all;auto st=chrono::steady_clock::now();
 #pragma omp parallel for schedule(dynamic,1)
 for(int z=lo;z<hi;z++){U Aset=red[z],p=flag(R,Aset);int aa[5],bb[9],i=0,j=0;for(int u=0;u<N;u++)if(Aset>>u&1)aa[i++]=u;else bb[j++]=u;assert(aa[0]==0&&i==5&&j==9);Count c;set<Rec>bad;Test test;for(U slots:blue){int apos[5],bpos[9],i=0,j=0;for(int x=0;x<N;x++)if(slots>>x&1)apos[i++]=x;else bpos[j++]=x;A B;U q=flag(R,slots);for(int step:{2,3}){for(int a=0;a<5;a++)B[apos[a]]=aa[(step*a)%5];for(auto&v:bad9){for(int b=0;b<9;b++)B[bpos[b]]=bb[v[b]];c.total++;int mate[N];for(int b=0;b<K;b++){mate[B[2*b]]=B[2*b+1];mate[B[2*b+1]]=B[2*b];}int u=0,k=0;do{u=mate[u^1];k++;}while(u);if(k!=K){c.disconnected++;continue;}if(test.four(p,q,B)){c.yes++;continue;}// Switch one D_R union D_B component of the original split.
// A different profile from (5,9) either refines a class of size 3 mod 4
// or yields (1,13) and thus the already certified W10 profile.
int dm[N];for(int i=0;i<K;i++){int a=B[2*i+1],b=B[(2*i+2)%N];dm[a]=b;dm[b]=a;}
U seen=0;bool alt=false;for(int u=0;u<N;u++)if(!(seen>>u&1)){int v=u,d=0;do{int x=v%2?(v+1)%N:(v+N-1)%N;assert(!(seen>>v&1)&&!(seen>>x&1));seen|=(1u<<v)|(1u<<x);d+=((Aset>>v&1)?1:-1)+((Aset>>x&1)?1:-1);v=dm[x];}while(v!=u);if(d!=0&&d!=-4){alt=true;break;}}
if(alt){c.alternate++;continue;}c.bad++;bad.insert(canon(R,p,B,q));}}}c.tests=test.calls;assert(c.total==c.disconnected+c.yes+c.alternate+c.bad);
 #pragma omp critical
 {all+=c;allbad.insert(bad.begin(),bad.end());cerr<<"word "<<z<<" mask "<<Aset<<" total "<<c.total<<" disconnect "<<c.disconnected<<" four "<<c.yes<<" alternate "<<c.alternate<<" bad "<<c.bad<<" canon "<<bad.size()<<" tests "<<c.tests<<"\n";}}
 for(auto&z:allbad){for(int i=0;i<N+2;i++)cout<<z[i]<<(i==N+1?'\n':' ');}cerr<<"TOTAL "<<all.total<<" disconnect "<<all.disconnected<<" four "<<all.yes<<" alternate "<<all.alternate<<" bad "<<all.bad<<" canon "<<allbad.size()<<" tests "<<all.tests<<" seconds "<<chrono::duration<double>(chrono::steady_clock::now()-st).count()<<"\n";}
