#include <algorithm>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <string>
#include <unordered_map>
#include <vector>
using namespace std;
using U=uint64_t;
int len(U p){return (63-__builtin_clzll(p))/4;}
int at(U p,int i){return (p>>(4*i))&15;}
U comp(U p){int n=len(p);U q=U(1)<<(4*n);for(int i=0;i<n;i++)q|=U(n-1-at(p,i))<<(4*i);return q;}
U rev(U p){int n=len(p);U q=U(1)<<(4*n);for(int i=0;i<n;i++)q|=U(at(p,i))<<(4*(n-1-i));return q;}
U inv(U p){int n=len(p);U q=U(1)<<(4*n);for(int i=0;i<n;i++)q|=U(i)<<(4*at(p,i));return q;}
U hash64(U x){x^=x>>30;x*=0xbf58476d1ce4e5b9ull;x^=x>>27;x*=0x94d049bb133111ebull;return x^(x>>31);}
U canon(U p){U q=inv(p);return min({p,comp(p),rev(p),comp(rev(p)),q,comp(q),rev(q),comp(rev(q))});}
U sum(U p,U q){int m=len(p),n=len(q);U z=p&((U(1)<<(4*m))-1);for(int i=0;i<n;i++)z|=U(at(q,i)+m)<<(4*(m+i));return z|(U(1)<<(4*(m+n)));}
U erase(U p,int j){int n=len(p),x=at(p,j);U q=U(1)<<(4*(n-1));for(int i=0,k=0;i<n;i++)if(i!=j){int y=at(p,i);q|=U(y-(y>x))<<(4*k++);}return q;}
U eraseblock(U p,int j,int k,int lo){int n=len(p);U q=U(1)<<(4*(n-k));for(int i=0,t=0;i<n;i++)if(i<j||i>=j+k){int y=at(p,i);q|=U(y-(y>=lo+k?k:0))<<(4*t++);}return q;}
string str(U p){string s;for(int i=0;i<len(p);i++){if(i)s+=',';s+=to_string(at(p,i)+1);}return s;}
vector<U>S[16],I[16];
void gen(int n){S[1]={16};I[1]=S[1];for(int k=2;k<=n;k++){vector<U>D;for(int j=1;j<k;j++)for(U p:I[j])for(U q:S[k-j])D.push_back(sum(p,q));S[k]=D;for(U p:D)I[k].push_back(comp(p));S[k].insert(S[k].end(),I[k].begin(),I[k].end());cerr<<"separable count "<<k<<" "<<S[k].size()<<"\n";}}
vector<U>badbottom(U p){vector<U>r;int n=len(p);for(int k=3;2*k<=n;k++)for(int j=0;j+2*k<=n;j++){int a0=n,a1=-1,b0=n,b1=-1;for(int i=0;i<k;i++){int a=at(p,j+i),b=at(p,j+k+i);a0=min(a0,a);a1=max(a1,a);b0=min(b0,b);b1=max(b1,b);}if(a1-a0!=k-1||b1-b0!=k-1)continue;bool direct=a1+1==b0,skew=b1+1==a0;if(!direct&&!skew)continue;bool eq=1;for(int i=0;i<k;i++)if(at(p,j+i)-a0!=at(p,j+k+i)-b0){eq=0;break;}if(!eq)continue;int ex=direct?-1:n;bool indecomp=1;for(int i=0;i<k-1;i++){int a=at(p,j+i)-a0;ex=direct?max(ex,a):min(ex,a);if(direct?ex==i:ex==k-i-1){indecomp=0;break;}}if(indecomp)r.push_back(eraseblock(p,j,k,a0));}sort(r.begin(),r.end());r.erase(unique(r.begin(),r.end()),r.end());return r;}
struct Node{U p;int n;vector<int> child;};
struct Down{
 vector<Node> nodes;unordered_map<U,int> id;vector<U> bits,bad;int N,W;
 Down(U p){add(p);for(size_t i=0;i<nodes.size();i++){U q=nodes[i].p;int n=nodes[i].n;vector<int> cc;for(int j=0;j<n;j++){U z=erase(q,j);if(z==1)continue;int k=add(z);if(find(cc.begin(),cc.end(),k)==cc.end())cc.push_back(k);}nodes[i].child=move(cc);}N=nodes.size();W=(N+63)/64;bits.assign(size_t(N)*W,0);bad.assign(W,0);for(int i=N-1;i>=0;i--){U*b=row(i);b[i/64]|=U(1)<<(i%64);for(int j:nodes[i].child){U*c=row(j);for(int k=0;k<W;k++)b[k]|=c[k];}}for(int i=0;i<N;i++)for(U q:badbottom(nodes[i].p)){auto it=id.find(q);assert(it!=id.end());U*b=row(it->second);for(int k=0;k<W;k++)bad[k]|=b[k];}}
 int add(U p){auto[it,b]=id.emplace(p,nodes.size());if(b)nodes.push_back({p,len(p),{}});return it->second;}
 U*row(int i){return bits.data()+size_t(i)*W;}
 bool below(int a,int b){return (row(b)[a/64]>>(a%64))&1;}
 bool safe(int i){return !(bad[i/64]>>(i%64)&1);}
};
struct Solver{
 Down &d;int s;vector<U> above;vector<unsigned> avail;unordered_map<U,bool> memo;long long calls=0,steps=0;
 Solver(Down &d,int s):d(d),s(s),above(d.W,0),avail(d.N,0){for(int i=0;i<d.N;i++)if(d.below(s,i)){above[i/64]|=U(1)<<(i%64);auto&cc=d.nodes[i].child;for(int k=0;k<(int)cc.size();k++)if(d.below(s,cc[k]))avail[i]|=1u<<k;}}
 unsigned oldmask(int t,int j,unsigned pref){int b=d.nodes[t].child[j];unsigned old=0;for(int k=0;k<(int)d.nodes[b].child.size();k++)if(avail[b]>>k&1){int z=d.nodes[b].child[k];for(unsigned x=pref;x;x&=x-1)if(d.below(z,d.nodes[t].child[__builtin_ctz(x)])){old|=1u<<k;break;}}return old;}
 bool admissible(int t,int j,unsigned pref,unsigned old){if(!pref)return true;int b=d.nodes[t].child[j];for(int w=0;w<d.W;w++){U common=0,cover=0;for(unsigned x=pref;x;x&=x-1)common|=d.row(d.nodes[t].child[__builtin_ctz(x)])[w];common&=d.row(b)[w]&above[w];if(!common)continue;for(unsigned x=old;x;x&=x-1)cover|=d.row(d.nodes[b].child[__builtin_ctz(x)])[w];if(common&~cover)return false;}return true;}
 bool solve(int t,unsigned forced){++calls;int r=d.nodes[t].n-d.nodes[s].n;if(r<=2)return true;unsigned all=avail[t];assert((forced&all)==forced);U key=(U(t)<<16)|forced;auto mi=memo.find(key);if(mi!=memo.end())return mi->second;vector<int8_t> dp(1u<<d.nodes[t].child.size(),-1);bool ok=extend(t,forced,0,dp);memo.emplace(key,ok);return ok;}
 bool extend(int t,unsigned forced,unsigned pref,vector<int8_t>&dp){++steps;unsigned all=avail[t];if(pref==all)return true;if(dp[pref]>=0)return dp[pref];unsigned eligible=(forced&~pref)?(forced&~pref):(all&~pref);for(unsigned x=eligible;x;x&=x-1){int j=__builtin_ctz(x);unsigned old=oldmask(t,j,pref);if(admissible(t,j,pref,old)&&solve(d.nodes[t].child[j],old)&&extend(t,forced,pref|(1u<<j),dp)){dp[pref]=1;return true;}}dp[pref]=0;return false;}
};
long long tested=0,intervals=0,calls=0,steps=0;int maxnodes=0;
bool check(U t,int rlo,int rhi,bool principal){Down d(t);++tested;maxnodes=max(maxnodes,d.N);for(int s=1;s<d.N;s++){int r=len(t)-d.nodes[s].n;if(!d.safe(s)||r<rlo||r>rhi||(principal&&d.nodes[s].n!=1))continue;++intervals;Solver sol(d,s);bool ok=sol.solve(0,0);calls+=sol.calls;steps+=sol.steps;if(!ok){cout<<"NO_DUAL_RAO sigma="<<str(d.nodes[s].p)<<" tau="<<str(t)<<" rank="<<r<<" nodes="<<d.N<<" states="<<sol.memo.size()<<" calls="<<sol.calls<<" steps="<<sol.steps<<endl;return false;}}return true;}
int main(int argc,char**argv){int lo=argc>1?atoi(argv[1]):5,hi=argc>2?atoi(argv[2]):lo,rlo=argc>3?atoi(argv[3]):3,rhi=argc>4?atoi(argv[4]):14,principal=argc>5?atoi(argv[5]):0,shard=argc>6?atoi(argv[6]):0,shards=argc>7?atoi(argv[7]):1;assert(hi<=14&&lo>=2&&shard>=0&&shard<shards);gen(hi);auto start=chrono::steady_clock::now();for(int n=lo;n<=hi;n++){long long t0=tested,i0=intervals;for(U t:S[n])if(t==canon(t)&&hash64(t)%shards==U(shard)){if(!check(t,rlo,rhi,principal))return 1;if(tested%10000==0)cerr<<"progress "<<tested<<" intervals "<<intervals<<" calls "<<calls<<" steps "<<steps<<" maxnodes "<<maxnodes<<" secs "<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<"\n";}cout<<"DONE n="<<n<<" tops="<<tested-t0<<" intervals="<<intervals-i0<<" calls="<<calls<<" steps="<<steps<<" maxnodes="<<maxnodes<<" secs="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;}return 0;}
