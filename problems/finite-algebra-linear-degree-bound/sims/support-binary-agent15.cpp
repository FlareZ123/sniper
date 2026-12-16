#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <iostream>
#include <immintrin.h>
#include <vector>
using namespace std; using U=uint64_t; using V=vector<U>;
struct Algebra {
 int n,N,W,B;vector<array<int,8>> laws;vector<vector<int>> pats;array<V,8> c;
 V mul(const V& x,const V& y)const {V v(2*W+1);for(int i=0;i<W;i++){
 U ee=x[i]&y[i],ef=x[i]&y[W+i],fe=x[W+i]&y[i],ff=x[W+i]&y[W+i];
 v[i]=(ee&c[0][i])^(ef&c[2][i])^(fe&c[4][i])^(ff&c[6][i]);
 v[W+i]=(ee&c[1][i])^(ef&c[3][i])^(fe&c[5][i])^(ff&c[7][i]);}
 v.back()=x.back()&y.back()&1;return v;}
 Algebra(int n_):n(n_){int count=1;for(int i=0;i<n;i++)count*=3;
 for(int z=0;z<count;z++){int t=z;vector<int> p(n);for(int i=0;i<n;i++){p[i]=1+t%3;t/=3;}
 if(p[0]!=1)continue;int d=0;for(int i:p)if(i!=1){d=i;break;}if(d==3)continue;
 for(int k=0;k<(d?256:64);k++){int bits=d?k:(k<<2)|2;array<int,8> a;for(int i=0;i<8;i++)a[i]=(bits>>i)&1;laws.push_back(a);pats.push_back(p);}}
 N=laws.size();W=(N+63)/64;B=2*W+1;for(auto&v:c)v.assign(W,0);for(int j=0;j<N;j++)for(int k=0;k<8;k++)c[k][j/64]|=U(laws[j][k])<<(j%64);}
 V gen(int i)const{V v(B);for(int j=0;j<N;j++){int p=pats[j][i];if(p&1)v[j/64]|=1ull<<(j%64);if(p&2)v[W+j/64]|=1ull<<(j%64);}v.back()=3;return v;}
};
// Older rows are frozen during each degree. New rows have zero coordinates
// on all older pivots; lookup tables eliminate blocks of 8 older pivots.
struct Span {
 int B,rank=0;vector<V> piv;vector<vector<V>> bucket;
 struct Block {int wi;U mask;vector<int> bits;vector<V> tab;};
 vector<Block> old;vector<int> current;
 Span(int B_):B(B_),piv(B*64),bucket(2){}
 static inline void add(V&x,const V&y,int m){for(int i=0;i<=m;i++)x[i]^=y[i];}
 void prepare(int k){if((int)bucket.size()<=k)bucket.resize(k+1);old.clear();current.clear();
 for(int wi=B-1;wi>=0;--wi){vector<int> bits;for(int b=63;b>=0;--b)if(!piv[wi*64+b].empty())bits.push_back(b);
 for(int off=0;off<(int)bits.size();off+=8){Block bl;bl.wi=wi;bl.mask=0;for(int j=off;j<min(off+8,(int)bits.size());j++){bl.bits.push_back(bits[j]);bl.mask|=1ull<<bits[j];}
 reverse(bl.bits.begin(),bl.bits.end());int m=1<<bl.bits.size();bl.tab.resize(m);bl.tab[0].assign(wi+1,0);
 for(int s=1;s<m;s++){int b=63-__builtin_clzll((U)s),r=s^(1<<b),pb=bl.bits[b];const V &p=piv[64*wi+pb];int delta=0;for(int i=0;i<b;i++)if((p[wi]>>bl.bits[i])&1)delta|=1<<i;
 bl.tab[s]=bl.tab[r^delta];for(int i=0;i<=wi;i++)bl.tab[s][i]^=p[i];}old.push_back(move(bl));}}}
 bool insert(V v,int k){for(auto &bl:old){unsigned s=_pext_u64(v[bl.wi],bl.mask);if(s)add(v,bl.tab[s],bl.wi);}for(int i:current)if((v[i/64]>>(i%64))&1)add(v,piv[i],i/64);
 for(int wi=B-1;wi>=0;--wi)if(v[wi]){int i=64*wi+63-__builtin_clzll(v[wi]);assert(piv[i].empty());piv[i]=v;bucket[k].push_back(move(v));rank++;current.insert(lower_bound(current.begin(),current.end(),i,greater<int>()),i);return true;}return false;}
};
long long D(int n){long long T=(1ll<<n)-1,S=171*T*(T-1)/6+49*T;return n+T+2*S+T*(6*(1ll<<n)-5)+n*6*T+n*(n+1)/2;}
long long choose(int n,int k){long long c=1;for(int i=1;i<=k;i++)c=c*(n-i+1)/i;return c;}
long long exactSupport(int n){long long s=0;for(int j=1;j<=n;j++)s+=((n-j)&1?-1:1)*choose(n,j)*D(j);return s;}
int main(int argc,char**argv){int n=argc>1?atoi(argv[1]):3;assert(n>=1&&n<=4);Algebra a(n);int full=(1<<n)-1;vector<Span> spans;spans.reserve(full+1);for(int s=0;s<=full;s++)spans.emplace_back(a.B);
 for(int i=0;i<n;i++)spans[1<<i].insert(a.gen(i),1);vector<long long> target(full+1);for(int s=1;s<=full;s++)target[s]=exactSupport(__builtin_popcount(s));
 cout<<"n="<<n<<" laws="<<a.N<<" bits="<<a.B*64<<" full-support target="<<target[full]<<endl;
 for(int k=2;k<100;k++){auto begin=chrono::steady_clock::now();long long tested=0;for(int s=1;s<=full;s++)spans[s].prepare(k);
 for(int i=1;i<=k/2;i++){int j=k-i;for(int s=1;s<=full;s++)for(int t=1;t<=full;t++){int u=s|t;if(spans[u].rank==target[u])continue;if(i==j&&s>t)continue;auto&v=spans[s].bucket[i];auto&w=spans[t].bucket[j];
 for(size_t p=0;p<v.size()&&spans[u].rank<target[u];p++)for(size_t r=0;r<w.size()&&spans[u].rank<target[u];r++){if(i==j&&s==t&&r<p)continue;spans[u].insert(a.mul(v[p],w[r]),k);tested++;if(i!=j||s!=t||p!=r){spans[u].insert(a.mul(w[r],v[p]),k);tested++;}}}}
 long long sum=0;for(int s=1;s<=full;s++){assert(spans[s].rank<=target[s]);sum+=spans[s].rank;}cout<<k<<" rank="<<sum<<" full="<<spans[full].rank<<" tests="<<tested<<" seconds="<<chrono::duration<double>(chrono::steady_clock::now()-begin).count()<<endl;if(sum==D(n))break;}}
