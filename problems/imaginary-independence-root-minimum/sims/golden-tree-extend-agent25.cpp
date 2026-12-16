// Exact extension of Agent40's modular centroid search from n<=43 to 44,45.
#include <bits/stdc++.h>
using namespace std; using U=uint64_t; using W=__uint128_t;
constexpr U P=2305843009213693921ULL,X=877649656247836069ULL;
U mul(U a,U b){return W(a)*b%P;}U pw(U a,U n){U b=1;for(;n;n>>=1,a=mul(a,a))if(n&1)b=mul(a,b);return b;}
void prime_certificate(){U m=P-1;for(U q:{2,3,5,17,29,43,113,127,15790321}){assert(m%q==0);for(U d=2;d*d<=q;d++)assert(q%d);while(m%q==0)m/=q;assert(pw(14,(P-1)/q)!=1);}assert(m==1&&pw(14,P-1)==1);assert((mul(mul(X,X),mul(X,X))+3*mul(X,X)+1)%P==0);}
vector<vector<U>> R(32);
template<class F> void rec(int rem,int sn,size_t si,U a,int kmax,F &emit){if(rem==0){emit(a);return;}for(int k=sn;k<=min(rem,kmax);k++){auto &v=R[k];size_t j0=(k==sn?si:0);if(k*2>rem&&k<rem)continue;for(size_t j=j0;j<v.size();j++)rec(rem-k,k,j,mul(a,v[j]),kmax,emit);}}
void inv_all(vector<U>&v){size_t n=v.size();constexpr size_t CH=1<<20;vector<U> pre(CH+1);for(size_t lo=0;lo<n;lo+=CH){size_t len=min(CH,n-lo);pre[0]=1;for(size_t i=0;i<len;i++){assert(v[lo+i]);pre[i+1]=mul(pre[i],v[lo+i]);}U inv=pw(pre[len],P-2);for(size_t i=len;i-->0;){U t=v[lo+i];v[lo+i]=mul(inv,pre[i]);inv=mul(inv,t);}assert(inv==1);}}
// Coefficients of product_j (1-z^j)^(-|R[j]|), up to n, count all enumerated
// forests before modular deduplication. Use 128-bit and verify reserve fits.
size_t count_forest(int n,int kmax){vector<W> v(n+1);v[0]=1;for(int j=1;j<=min(n,kmax);j++){vector<W>w(n+1);W c=1;for(int r=0;r*j<=n;r++){if(r)c=c*(R[j].size()+r-1)/r;for(int i=0;i+r*j<=n;i++)w[i+r*j]+=v[i]*c;}v=move(w);}assert(v[n]<=SIZE_MAX);return size_t(v[n]);}
void gen(int k){vector<U>prod;size_t expect=count_forest(k-1,k-1);prod.reserve(expect);auto emit=[&](U a){prod.push_back(a);};rec(k-1,1,0,1,k-1,emit);assert(prod.size()==expect);sort(prod.begin(),prod.end());prod.erase(unique(prod.begin(),prod.end()),prod.end());inv_all(prod);for(auto &a:prod){a=mul(X,a)+1;if(a==P)a=0;assert(a);}R[k]=move(prod);cerr<<"order="<<k<<" forests="<<expect<<" ratio states="<<R[k].size()<<endl;}
struct Table{vector<U> keys;size_t mask;Table(size_t n){size_t cap=1;while(cap<n+n/3+1)cap*=2;keys.assign(cap,0);mask=cap-1;}static U hash(U a){a^=a>>30;a*=0xbf58476d1ce4e5b9ull;a^=a>>27;a*=0x94d049bb133111ebull;return a^(a>>31);}void insert(U a){assert(a);size_t i=hash(a)&mask;while(keys[i]&&keys[i]!=a)i=(i+1)&mask;keys[i]=a;}bool get(U a)const{size_t i=hash(a)&mask;while(keys[i]&&keys[i]!=a)i=(i+1)&mask;return keys[i]!=0;}};
int main(int argc,char**argv){prime_certificate();int lo=argc>1?atoi(argv[1]):18,hi=argc>2?atoi(argv[2]):22;assert(lo>=18&&hi<=22&&lo<=hi);for(int k=1;k<=hi;k++)gen(k);uint64_t total=0;for(int k=lo;k<=hi;k++){Table targets(R[k].size()); // invert in bounded chunks, retaining R[k]
 constexpr size_t CH=1<<20;vector<U> buf;for(size_t i=0;i<R[k].size();i+=CH){size_t j=min(R[k].size(),i+CH);buf.assign(R[k].begin()+i,R[k].begin()+j);inv_all(buf);for(U x:buf)targets.insert(mul(P-X,x));}
 for(int N:{44,45}){int s=N-1-k;uint64_t seen=0,hits=0;auto emit=[&](U a){seen++;if(targets.get(a)){hits++;if(hits<=10)cerr<<"MODULAR HIT size="<<N<<" branch="<<k<<" forest="<<s<<" product="<<a<<endl;}};rec(s,1,0,1,k,emit);assert(seen==count_forest(s,k));total+=seen;cerr<<"order="<<N<<" largest="<<k<<" remainder="<<s<<" forests="<<seen<<" hits="<<hits<<endl;if(hits)return 2;}}
cout<<"PASS largest="<<lo<<".."<<hi<<" n=44,45 exact tests="<<total<<endl;}
