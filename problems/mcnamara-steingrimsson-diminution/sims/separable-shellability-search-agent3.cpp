#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <random>
#include <string>
#include <unordered_map>
#include <vector>
using namespace std;
using U=uint64_t;
int len(U p){return (63-__builtin_clzll(p))/4;}
int at(U p,int i){return (p>>(4*i))&15;}
U pack(const int *a,int n){U p=U(1)<<(4*n);for(int i=0;i<n;i++)p|=U(a[i])<<(4*i);return p;}
U comp(U p){int n=len(p);U q=U(1)<<(4*n);for(int i=0;i<n;i++)q|=U(n-1-at(p,i))<<(4*i);return q;}
U rev(U p){int n=len(p);U q=U(1)<<(4*n);for(int i=0;i<n;i++)q|=U(at(p,i))<<(4*(n-1-i));return q;}
U inv(U p){int n=len(p);U q=U(1)<<(4*n);for(int i=0;i<n;i++)q|=U(i)<<(4*at(p,i));return q;}
U canonical(U p){U q=inv(p);return min({p,comp(p),rev(p),comp(rev(p)),q,comp(q),rev(q),comp(rev(q))});}
U sum(U p,U q){int m=len(p),n=len(q);U z=p&((U(1)<<(4*m))-1);for(int i=0;i<n;i++)z|=U(at(q,i)+m)<<(4*(m+i));return z|(U(1)<<(4*(m+n)));}
U erase_one(U p,int j){int n=len(p),x=at(p,j);U q=U(1)<<(4*(n-1));for(int i=0,k=0;i<n;i++)if(i!=j){int y=at(p,i);q|=U(y-(y>x))<<(4*k++);}return q;}
U erase_run(U p,int j,int k,int lo){int n=len(p);U q=U(1)<<(4*(n-k));for(int i=0,t=0;i<n;i++)if(i<j||i>=j+k){int y=at(p,i);q|=U(y-(y>=lo+k?k:0))<<(4*t++);}return q;}
string str(U p){string s;for(int i=0;i<len(p);i++){if(i)s+=',';s+=to_string(at(p,i)+1);}return s;}
vector<U> S[16],I[16];
void generate(int n){S[1]={16};I[1]=S[1];for(int k=2;k<=n;k++){vector<U>D;for(int j=1;j<k;j++)for(U p:I[j])for(U q:S[k-j])D.push_back(sum(p,q));S[k]=D;for(U p:D)I[k].push_back(comp(p));S[k].insert(S[k].end(),I[k].begin(),I[k].end());cerr<<"separable count "<<k<<" "<<S[k].size()<<"\n";}}
// All bad bottom endpoints directly below a fixed upper, by the new characterization.
vector<U> duplicate_bottoms(U p){vector<U> ans;int n=len(p);for(int k=3;2*k<=n;k++)for(int j=0;j+2*k<=n;j++){int a0=n,a1=-1,b0=n,b1=-1;for(int i=0;i<k;i++){int a=at(p,j+i),b=at(p,j+k+i);a0=min(a0,a);a1=max(a1,a);b0=min(b0,b);b1=max(b1,b);}if(a1-a0!=k-1||b1-b0!=k-1)continue;bool direct=a1+1==b0,skew=b1+1==a0;if(!direct&&!skew)continue;bool equal=true;for(int i=0;i<k;i++)if(at(p,j+i)-a0!=at(p,j+k+i)-b0){equal=false;break;}if(!equal)continue;int ex=direct?-1:n;bool indecomp=true;for(int i=0;i<k-1;i++){int a=at(p,j+i)-a0;ex=direct?max(ex,a):min(ex,a);if(direct?ex==i:ex==k-i-1){indecomp=false;break;}}if(indecomp)ans.push_back(erase_run(p,j,k,a0));}sort(ans.begin(),ans.end());ans.erase(unique(ans.begin(),ans.end()),ans.end());return ans;}
struct Node{U p;int n;vector<int> child;};
struct Downset{
 vector<Node> nodes;unordered_map<U,int> id;vector<U> bits,bad;int N,W;
 Downset(U p){nodes.reserve(1024);id.reserve(1024);add(p);for(size_t i=0;i<nodes.size();i++){U q=nodes[i].p;int n=nodes[i].n;vector<int> cc;for(int j=0;j<n;j++){U z=erase_one(q,j);if(z==1)continue;cc.push_back(add(z));}sort(cc.begin(),cc.end());cc.erase(unique(cc.begin(),cc.end()),cc.end());nodes[i].child=move(cc);}N=nodes.size();W=(N+63)/64;bits.assign(size_t(N)*W,0);bad.assign(W,0);for(int i=N-1;i>=0;i--){U *b=row(i);b[i/64]|=U(1)<<(i%64);for(int j:nodes[i].child){U *c=row(j);for(int k=0;k<W;k++)b[k]|=c[k];}}
 for(int i=0;i<N;i++){for(U q:duplicate_bottoms(nodes[i].p)){auto it=id.find(q);assert(it!=id.end());U *b=row(it->second);for(int k=0;k<W;k++)bad[k]|=b[k];}}
 }
 int add(U p){auto [it,b]=id.emplace(p,nodes.size());if(b)nodes.push_back({p,len(p),{}});return it->second;}
 U *row(int i){return bits.data()+size_t(i)*W;}
 bool below(int a,int b){return (row(b)[a/64]>>(a%64))&1;}
 bool safe(int i){return ((bad[i/64]>>(i%64))&1)==0;}
 template<class F> void foreach_below(int i,F f){U *b=row(i);for(int w=0;w<W;w++){U x=b[w];while(x){int j=64*w+__builtin_ctzll(x);x&=x-1;if(j!=i)f(j);}}}
};
struct DSU{vector<int> p;DSU(int n):p(n){iota(p.begin(),p.end(),0);}int root(int x){while(x!=p[x]){p[x]=p[p[x]];x=p[x];}return x;}bool unite(int a,int b){a=root(a);b=root(b);if(a==b)return false;p[a]=b;return true;}};
// Exact first homology over GF(2): eliminate triangle boundaries in the graph cycle basis.
int h1(Downset &d,int s){vector<int>v;for(int i=1;i<d.N;i++)if(i!=s&&d.below(s,i))v.push_back(i);int n=v.size();if(n<2)return 0;DSU ds(n);vector<int> e(size_t(n)*n,-2);vector<vector<int>> adj(n);int c=0;for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)if(d.below(v[j],v[i])){e[size_t(i)*n+j]=ds.unite(i,j)?-1:c++;adj[i].push_back(j);}if(c==0)return 0;int W=(c+63)/64;vector<U> basis(size_t(c)*W,0),b(W);vector<char> pivot(c);int rank=0;for(int i=0;i<n;i++)for(int j:adj[i])for(int k:adj[j]){fill(b.begin(),b.end(),0);for(int z:{e[size_t(i)*n+j],e[size_t(j)*n+k],e[size_t(i)*n+k]})if(z>=0)b[z/64]^=U(1)<<(z%64);for(int w=W-1;w>=0;){if(!b[w]){--w;continue;}int z=w*64+63-__builtin_clzll(b[w]);if(!pivot[z]){pivot[z]=1;copy(b.begin(),b.end(),basis.data()+size_t(z)*W);rank++;break;}U* a=basis.data()+size_t(z)*W;for(int t=0;t<=w;t++)b[t]^=a[t];}if(rank==c)return 0;}return c-rank;}
long long tested=0,safe_count=0,hom_count=0;int max_nodes=0;
bool check(U t,int homRankLo,int homRankHi){Downset d(t);++tested;max_nodes=max(max_nodes,d.N);vector<long long> accum(d.N,0);for(int i=0;i<d.N;i++){if(!d.safe(i))continue;int r=len(t)-d.nodes[i].n;long long mu=i==0?1:-accum[i];safe_count++;if((r&1)?mu>0:mu<0){cout<<"WRONG SIGN sigma="<<str(d.nodes[i].p)<<" tau="<<str(t)<<" rank="<<r<<" mu="<<mu<<endl;return false;}d.foreach_below(i,[&](int j){if(d.safe(j))accum[j]+=mu;});if(r>=homRankLo&&r<=homRankHi){++hom_count;int h=h1(d,i);if(h){cout<<"NONZERO H1 sigma="<<str(d.nodes[i].p)<<" tau="<<str(t)<<" rank="<<r<<" mu="<<mu<<" H1_F2="<<h<<endl;return false;}}}return true;}
int main(int argc,char**argv){int lo=argc>1?atoi(argv[1]):10,hi=argc>2?atoi(argv[2]):lo,homLo=argc>3?atoi(argv[3]):4,homHi=argc>4?atoi(argv[4]):3;int shard=argc>5?atoi(argv[5]):0,shards=argc>6?atoi(argv[6]):1;assert(hi<=14&&lo>=2&&shard>=0&&shard<shards);generate(hi);auto start=chrono::steady_clock::now();for(int n=lo;n<=hi;n++){long long t0=tested,s0=safe_count,h0=hom_count;for(U t:S[n])if(t==canonical(t)&&t%shards==U(shard)){if(!check(t,homLo,homHi))return 1;if(tested%10000==0)cerr<<"progress "<<tested<<" safe "<<safe_count<<" hom "<<hom_count<<" maxnodes "<<max_nodes<<" seconds "<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<"\n";}cout<<"DONE n="<<n<<" tops="<<tested-t0<<" safe="<<safe_count-s0<<" H1="<<hom_count-h0<<" maxnodes="<<max_nodes<<" seconds="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;}return 0;}
