// Independent exact reconstruction of the paired-boundary and compressed-complement
// enumeration for prescribed Fulkerson covers, Agent23.
// g++ -O3 -std=c++20 prism_review23.cpp -o prism_review23
#include <algorithm>
#include <array>
#include <bit>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <numeric>
#include <set>
#include <string>
#include <vector>
using namespace std;
using Mask=uint32_t;using Seq=vector<int>;using U64=uint64_t;
int pc(Mask x){return popcount(x);}
Seq ident(int n){Seq r(n);iota(r.begin(),r.end(),0);return r;}
// All selected positions in a cyclic order of odd circumference must have
// alternating parity in increasing linear order, and odd cardinality.
bool alternates(Mask m,Mask odd){if(!(pc(m)&1))return false;int last=-1;while(m){int i=countr_zero(m);m&=m-1;int p=(odd>>i)&1;if(last==p)return false;last=p;}return true;}
Mask positionalParity(int k,int gaps){Mask ans=0;int p=0;for(int i=0;i<2*k;i++){if(p)ans|=Mask(1)<<i;p^=(i%2==0?1:((gaps>>(i/2))&1));}assert(p==1);return ans;}
int reverseBits(int p,int k){int q=0;for(int i=0;i<k;i++)q|=((p>>i)&1)<<(k-1-i);return q;}
int rot(int p,int k,int t){return ((p<<t)|(p>>(k-t)))&((1<<k)-1);}
struct Bound{int p,q;Seq b;};
// Generate exactly all partitions by their increasing restricted-growth word.
vector<array<Mask,4>> partitions4(int n){vector<array<Mask,4>> out;array<Mask,4> a{};a[0]=1;auto rec=[&](auto&&self,int i,int used)->void{if(i==n){if(used==4&&all_of(a.begin(),a.end(),[](Mask x){return pc(x)%2==1;}))out.push_back(a);return;}for(int c=0;c<min(used+1,4);c++){a[c]|=Mask(1)<<i;self(self,i+1,max(used,c+1));a[c]^=Mask(1)<<i;}};rec(rec,1,1);return out;}
vector<Bound> badBoundaries(int k){int n=2*k;Mask full=(Mask(1)<<n)-1;vector<int> gaps;for(int p=0;p<(1<<k);p++)if((pc(p)+k)%2)gaps.push_back(p);assert(gaps.size()<64);U64 all=(U64(1)<<gaps.size())-1;vector<U64> flags(full+1);for(Mask m=1;m<=full;m++)for(int j=0;j<(int)gaps.size();j++)if(alternates(m,positionalParity(k,gaps[j])))flags[m]|=U64(1)<<j;
 auto parts=partitions4(n);vector<Bound> bad;U64 total=0;
 for(int j=0;j<(int)gaps.size();j++){int p=gaps[j];int canon=p;for(int t=0;t<k;t++)canon=min({canon,rot(p,k,t),rot(reverseBits(p,k),k,t)});if(canon!=p)continue;
 vector<vector<Mask>> req;for(auto a:parts){if(any_of(a.begin(),a.end(),[&](Mask m){return !((flags[m]>>j)&1);}))continue;vector<Mask> v;for(Mask m:a)if(pc(m)>1)v.push_back(m);req.push_back(v);}sort(req.begin(),req.end(),[](auto const&a,auto const&b){return a.size()<b.size();});
 Seq b=ident(n);vector<Mask> trans(full+1);U64 cases=0,fail=0;do{ // B is position-to-label, NOT the previous author's label-to-position permutation.
 array<Mask,16> images{};for(int i=0;i<n;i++)images[b[i]]=Mask(1)<<i;
 for(Mask m=1;m<=full;m++){Mask low=m&-m;trans[m]=trans[m^low]|images[countr_zero(low)];}
 U64 ok=0;for(auto const&v:req){U64 f=all;for(Mask m:v)f&=flags[trans[m]];ok|=f;if(ok==all)break;}for(int h=0;h<(int)gaps.size();h++)if(!((ok>>h)&1)){bad.push_back({p,gaps[h],b});fail++;}cases+=gaps.size();
 }while(next_permutation(b.begin()+1,b.end()));total+=cases;cerr<<"boundary k="<<k<<" p="<<p<<" red_partitions="<<req.size()<<" cases="<<cases<<" bad="<<fail<<"\n";}
 cerr<<"boundary total "<<total<<" bad "<<bad.size()<<"\n";return bad;}
Seq canonical(const Seq&B){int n=B.size();Seq best(n,n);for(int s:{1,-1})for(int t=0;t<n;t++){Seq q;for(int x:B)q.push_back((s*x+t+n)%n);auto i=find(q.begin(),q.end(),0);rotate(q.begin(),i,q.end());if(q[1]>q.back())reverse(q.begin()+1,q.end());best=min(best,q);}return best;}
Seq normalize(const Seq&R,const Seq&B){int n=R.size();Seq pos(n);for(int i=0;i<n;i++)pos[R[i]]=i;Seq b;for(int x:B)b.push_back(pos[x]);return canonical(b);}
struct TaitCheck{int n;Mask full,odd=0;vector<Mask> red;vector<bool> rgood;TaitCheck(int n):n(n),full((Mask(1)<<n)-1),rgood(full+1){for(int i=1;i<n;i+=2)odd|=Mask(1)<<i;for(Mask m=1;m<=full;m++)if(alternates(m,odd)){red.push_back(m);rgood[m]=true;}}
 bool operator()(const Seq&B)const{array<Mask,32> pos{};for(int i=0;i<n;i++)pos[B[i]]=Mask(1)<<i;vector<bool> common(full+1);for(Mask a:red){Mask b=0,m=a;while(m){int i=countr_zero(m);m&=m-1;b|=pos[i];}common[a]=alternates(b,odd);}for(Mask a:red)if(pc(a)<=n/3&&common[a]){Mask r=full^a,lo=r&-r;for(Mask b=(r-1)&r;b;b=(b-1)&r)if((b&lo)&&common[b]&&common[r^b])return true;}return false;}
};
set<Seq> bad9(){TaitCheck check(9);Seq B=ident(9);set<Seq> out;int num=0;do{if(B[1]>B.back())continue;if(!check(B)){out.insert(canonical(B));num++;}}while(next_permutation(B.begin()+1,B.end()));cerr<<"bad9 rooted "<<num<<" canonical "<<out.size()<<"\n";assert(num==54&&out.size()==5);return out;}
Seq insertAt(Seq a,int i,const Seq&b){a.insert(a.begin()+i,b.begin(),b.end());return a;}
set<Seq> expand13(const set<Seq>&c9){Seq R=ident(9),tail{9,10,11,12};set<Seq> candidates;for(auto const&B:c9){for(int a=0;a<9;a++)for(int b=0;b<9;b++){Seq z=tail;do{candidates.insert(normalize(insertAt(R,a,tail),insertAt(B,b,z)));}while(next_permutation(z.begin(),z.end()));}for(int a=0;a<9;a++){int b=find(B.begin(),B.end(),a)-B.begin();Seq rr=R,bb=B;rr.erase(rr.begin()+a);bb.erase(bb.begin()+b);Seq z{a,9,10,11,12};Seq rr1=insertAt(rr,a,z);do{candidates.insert(normalize(rr1,insertAt(bb,b,z)));}while(next_permutation(z.begin(),z.end()));}}cerr<<"13 candidates "<<candidates.size()<<"\n";TaitCheck check(13);set<Seq> out;for(auto const&B:candidates)if(!check(B))out.insert(B);cerr<<"bad13 canonical "<<out.size()<<"\n";assert(candidates.size()==6308&&out.size()==344);return out;}
vector<Seq> roots(const set<Seq>&a){set<Seq> out;for(auto const&B:a){int n=B.size();for(int s:{1,-1})for(int t=0;t<n;t++){Seq q;for(int x:B)q.push_back((s*x+t+n)%n);for(int rev=0;rev<2;rev++){for(int i=0;i<n;i++){out.insert(q);rotate(q.begin(),q.begin()+1,q.end());}reverse(q.begin(),q.end());}}}return {out.begin(),out.end()};}
vector<Seq> comp(int k,int m,int gaps){vector<Seq> out;Seq a(k);auto rec=[&](auto&&self,int i,int rem)->void{if(i==k){if(!rem)out.push_back(a);return;}for(int t=1-((gaps>>i)&1);t<=rem;t+=2){a[i]=t;self(self,i+1,rem-t);}};rec(rec,0,m);return out;}
// independent actual adjacency predicates. Start square search with BLUE edge,
// and search 8-circuits from the minimum label with BLUE first.
constexpr int N=19;using Ord=array<int,N>;using Adj=array<Mask,N>;using Nbr=array<array<int,2>,N>;
struct Layer{Ord order;Adj adj{};Nbr nbr{};Layer(Ord x):order(x){for(int i=0;i<N;i++){int v=x[i],u=x[(i+N-1)%N],w=x[(i+1)%N];nbr[v]={u,w};adj[v]=(Mask(1)<<u)|(Mask(1)<<w);}}};
Ord make(const Seq&W,const Seq&a,const Seq&C){Ord o{};int j=0,c=0;for(int i=0;i<(int)a.size();i++){o[j++]=W[2*i];o[j++]=W[2*i+1];for(int t=0;t<a[i];t++)o[j++]=W.size()+C[c++];}assert(j==N&&c==(int)C.size());return o;}
int test(const Layer&R,const Ord&blue){for(int i=0;i<N;i++)if(R.adj[blue[i]]&(Mask(1)<<blue[(i+1)%N]))return 0;Layer B(blue);for(int i=0;i<N;i++){int u=blue[i],v=blue[(i+1)%N];Mask x=B.adj[R.nbr[u][0]]|B.adj[R.nbr[u][1]];if(x&R.adj[v])return 1;}
 for(int s=0;s<N;s++){Mask smaller=(Mask(1)<<(s+1))-1;auto dfs=[&](auto&&self,int v,int d,Mask used)->bool{if(d==7)return R.adj[v]&(Mask(1)<<s);Mask z=(d%2?R.adj[v]:B.adj[v])&~(used|smaller);while(z){int w=countr_zero(z);z&=z-1;if(self(self,w,d+1,used|(Mask(1)<<w)))return true;}return false;};if(dfs(dfs,s,0,Mask(1)<<s))return 2;}return 3;}
void lift(const vector<Bound>&bad,const vector<Seq>&C,int lo,int hi){array<U64,4> sum{};for(int i=lo;i<hi;i++){auto const&d=bad[i];int w=d.b.size(),k=w/2,m=N-w;auto aa=comp(k,m,d.p),bb=comp(k,m,d.q);array<U64,4> cnt{};auto c0=ident(m),w0=ident(w);for(auto const&a:aa){Layer R(make(w0,a,c0));for(auto const&b:bb){ // calculate positions once
 Ord sk=make(d.b,b,c0);for(auto const&c:C){Ord B=sk;for(int&v:B)if(v>=w)v=w+c[v-w];int z=test(R,B);cnt[z]++;if(z==3){cerr<<"uncovered boundary "<<i<<" red ";for(int v:R.order)cerr<<v<<",";cerr<<" blue ";for(int v:B)cerr<<v<<",";cerr<<"\n";abort();}}}}
 for(int j=0;j<4;j++)sum[j]+=cnt[j];if(i<4||i%20==0||i+1==hi)cerr<<"lift "<<i<<" "<<cnt[0]<<" "<<cnt[1]<<" "<<cnt[2]<<" "<<cnt[3]<<"\n";}
 cout<<"TOTAL lift "<<lo<<".."<<hi<<" "<<sum[0]<<" "<<sum[1]<<" "<<sum[2]<<" "<<sum[3]<<"\n";}
void writeRows(const string&name,const vector<Seq>&v){ofstream f(name);for(auto const&a:v){for(int x:a)f<<x<<" ";f<<"\n";}}
int main(int argc,char**argv){string mode=argc>1?argv[1]:"all";auto c9=bad9();if(mode=="c9")return 0;auto c13=expand13(c9);auto r9=roots(c9),r13=roots(c13);assert(r9.size()==972&&r13.size()==217672);cerr<<"rooted 9 "<<r9.size()<<" 13 "<<r13.size()<<"\n";if(mode=="compress")return 0;int k=mode=="6"?3:5;auto bad=badBoundaries(k);assert(bad.size()==(k==3?2:124));int lo=argc>2?atoi(argv[2]):0,hi=argc>3?atoi(argv[3]):bad.size();assert(lo>=0&&hi<=(int)bad.size()&&lo<=hi);lift(bad,k==3?r13:r9,lo,hi);}
