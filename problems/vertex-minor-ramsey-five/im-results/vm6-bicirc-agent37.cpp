// Exact E6 decisions and one-vertex extension exclusion.
#include <array>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <vector>
using U=uint32_t; using V=std::vector<U>;
int wt(U x){return __builtin_popcount(x);} int first(U x){return __builtin_ctz(x);}
void validate(const V&a){int n=a.size();assert(n<32);for(int i=0;i<n;i++){assert(!(a[i]>>i&1));assert(a[i]<(1u<<n));for(int j=0;j<n;j++)assert((a[i]>>j&1)==(a[j]>>i&1));}}
struct Search{
 int n,limit; V a; std::array<int,32> choice{}; uint64_t nodes=0,leaves=0,marked=0; bool all; std::vector<unsigned char> covered;
 struct State{std::array<U,32>x{},z{};};
 Search(V g,int k,bool enumerate=false):n(g.size()),limit(n-k),a(std::move(g)),all(enumerate),covered(enumerate?1u<<n:0){validate(a);}
 bool leaf(){++leaves;if(!all)return true;std::array<U,32>basis{};V span{0};for(int i=0;i<n;i++){U r=choice[i]==0?1u<<i:a[i]^(choice[i]==2?1u<<i:0);while(r){int p=first(r);if(basis[p])r^=basis[p];else{basis[p]=r;size_t m=span.size();for(size_t j=0;j<m;j++)span.push_back(span[j]^r);break;}}}assert(span.size()==(1u<<limit));for(U x:span)if(!covered[x]){covered[x]=1;++marked;}return marked==covered.size();}
 bool dfs(const State&st,U left,int rank){++nodes;for(U q=left;q;q&=q-1){int i=first(q);U x=st.x[i],z=st.z[i];if(!x||!z||x==z){choice[i]=!x?0:!z?1:2;left^=1u<<i;}}if(!left)return leaf();if(rank==limit)return false;
 int pivot=-1,score=-1;U vals[3]{};for(U q=left;q;q&=q-1){int i=first(q);U x=st.x[i],z=st.z[i];int s=96-wt(x)-wt(z)-wt(x^z);if(s>score){score=s;pivot=i;vals[0]=x;vals[1]=z;vals[2]=x^z;}}
 assert(pivot>=0);left^=1u<<pivot;int order[3]={0,1,2};if(!all)std::sort(order,order+3,[&](int x,int y){return wt(vals[x])<wt(vals[y]);});
 for(int j:order){U r=vals[j],p=r&(-r);State next=st;for(U q=left;q;q&=q-1){int i=first(q);if(next.x[i]&p)next.x[i]^=r;if(next.z[i]&p)next.z[i]^=r;}choice[pivot]=j;if(dfs(next,left,rank+1))return true;}return false;}
 bool run(){State st;for(int i=0;i<n;i++){st.x[i]=1u<<i;st.z[i]=a[i];}return dfs(st,(1u<<n)-1,0);}
};
V circ(int n,U mask){V a(n);for(int i=0;i<n;i++)for(int j=0;j<n;j++)if(i!=j&&(mask>>(std::min((i-j+n)%n,(j-i+n)%n)-1)&1))a[i]|=1u<<j;return a;}
int dist(const V&a){int n=a.size(),best=n+1;U z=0,prev=0;for(U i=1;i<(1u<<n);i++){U x=i^(i>>1);z^=a[first(x^prev)];prev=x;best=std::min(best,wt(x|z));}return best;}
U transform(U mask,int m,int u,int t){U r=0;for(int i=0;i<m;i++)if(mask>>i&1)r|=1u<<((i*u+t)%m);return r;}
V bicirc(int m,U a,U b,U c){V v(2*m);auto aa=circ(m,a),bb=circ(m,b);for(int i=0;i<m;i++){v[i]=aa[i];v[m+i]=bb[i]<<m;}for(int i=0;i<m;i++)for(int j=0;j<m;j++)if(c>>((j-i+m)%m)&1){v[i]|=1u<<(m+j);v[m+j]|=1u<<i;}validate(v);return v;}
void extension(const V&a){Search e(a,5,true);assert(e.run());assert(e.marked==e.covered.size());std::cout<<"all "<<e.marked<<" extensions excluded\n";}
void circular(int n){uint64_t nodes=0,count=0;for(U m=0;m<(1u<<(n/2));m++){auto a=circ(n,m);Search s(a,6);bool good=s.run();nodes+=s.nodes;if(!good){++count;std::cout<<"avoid n "<<n<<" mask "<<m<<" distance "<<dist(a)<<"\n";if(n==18)extension(a);}}std::cout<<"DONE circ "<<n<<" tested "<<(1u<<(n/2))<<" avoid "<<count<<" nodes "<<nodes<<"\n";}
void doublecircular(int m){uint64_t test=0,count=0,nodes=0;for(U c=0;c<(1u<<m);c++){bool canon=true;for(int u=1;u<m&&canon;u++)if(std::gcd(u,m)==1)for(int t=0;t<m;t++)if(transform(c,m,u,t)<c){canon=false;break;}if(!canon)continue;for(U a=0;a<(1u<<(m/2));a++)for(U b=a;b<(1u<<(m/2));b++){V v=bicirc(m,a,b,c);Search s(v,6);bool ok=s.run();++test;nodes+=s.nodes;if(!ok){++count;std::cout<<"avoid bicirc "<<m<<" masks "<<a<<" "<<b<<" "<<c<<" distance "<<dist(v)<<"\n";if(m==9)extension(v);}}}std::cout<<"DONE bicirc "<<m<<" tested "<<test<<" avoid "<<count<<" nodes "<<nodes<<"\n";}
int main(int argc,char**argv){if(argc>1){doublecircular(atoi(argv[1]));return 0;}for(int n=18;n<=22;n++)circular(n);doublecircular(9);}
