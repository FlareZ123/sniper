// Exact trace-quotient weight enumerator for q=2, 5<=n<=7.
// g++ -O3 -march=native -fopenmp binary_fiber_orbits.cpp -o fiber
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using U=uint64_t;
struct Mask {U lo=0,hi=0; Mask operator^(Mask b)const{return {lo^b.lo,hi^b.hi};} Mask& operator^=(Mask b){lo^=b.lo;hi^=b.hi;return *this;} int wt()const{return __builtin_popcountll(lo)+__builtin_popcountll(hi);} void set(int i){if(i<64)lo|=U(1)<<i;else hi|=U(1)<<(i-64);}};
int n,Q,poly;
int mul(int a,int b){int z=0;while(b){if(b&1)z^=a;b>>=1;a<<=1;if(a&Q)a^=poly;}return z;}
int power(int a,int b){int r=1;while(b){if(b&1)r=mul(r,a);a=mul(a,a);b>>=1;}return r;}
int trace(int a){int r=0;for(int i=0;i<n;++i){r^=a;a=mul(a,a);}assert(r==0||r==1);return r;}
int rank_distance(std::vector<int> a){int best=n;for(int g=0;g<Q;++g){int piv[8]={},r=0;for(int j=0;j<n;++j){int x=1<<j,y=mul(g,x);for(int d=1;d<n;++d)y^=mul(a[d],power(x,1<<d));while(y){int b=31-__builtin_clz((unsigned)y);if(piv[b])y^=piv[b];else{piv[b]=y;++r;break;}}}if(r<best)best=r;}return best;}
int main(int argc,char**argv){assert(argc==3);n=std::stoi(argv[1]);Q=1<<n;poly=std::stoi(argv[2],nullptr,0); assert(n>=5&&n<=7&&poly>=Q&&poly<2*Q);for(int a=1;a<Q;++a)assert(power(a,Q-1)==1); // Every nonzero residue invertible.
std::vector<Mask> G;for(int d=1;d<n;++d)for(int j=0;j<n;++j){Mask mask;for(int x=1;x<Q;++x)if(trace(mul(1<<j,power(x,(1<<d)-1))))mask.set(x-1);G.push_back(mask);}
std::vector<int> seen(Q);std::vector<std::pair<int,int>> orbits;for(int a=0;a<Q;++a)if(!seen[a]){int b=a,len=0;do{assert(!seen[b]);seen[b]=1;++len;b=mul(b,b);}while(b!=a);orbits.emplace_back(a,len);}
std::array<U,128>A{},B{};std::array<U,8> ranks{};int k=n*(n-3), target=n==5?5:n==6?12:26;
#pragma omp parallel for schedule(dynamic)
for(int o=0;o<(int)orbits.size();++o){auto [a,len]=orbits[o];Mask w;for(int j=0;j<n;++j)if(a>>j&1)w^=G[n+j];std::array<U,128> aa{},bb{};for(U i=0;i<(U(1)<<k);++i){if(i)w^=G[2*n+__builtin_ctzll(i)];int t0=w.wt(),t1=(w^G[0]).wt();++aa[t0];++bb[t1];for(int c1=0;c1<=1;++c1){int t=c1?t1:t0;if(t==target||t==Q-1-target){U gray=i^(i>>1);std::vector<int> coeff(n);coeff[1]=c1;coeff[2]=a;for(int d=3;d<n;++d)coeff[d]=(gray>>(n*(d-3)))&(Q-1);int direct=0;for(int x=1;x<Q;++x){int v=0;for(int d=1;d<n;++d)v^=mul(coeff[d],power(x,(1<<d)-1));direct+=trace(v)^(t!=target);}assert(direct==target);int rd=rank_distance(coeff);U weight=U(len)*(c1?Q-1:1);
#pragma omp critical
{ranks[rd]+=weight;std::cout<<"witness "<<target<<" rank "<<rd<<" orbit_weight "<<weight<<" c="<<(t!=target)<<" coeff=";for(int d=1;d<n;++d)std::cout<<coeff[d]<<",";std::cout<<"\n";} } }}
#pragma omp critical
{for(int t=0;t<Q;++t){A[t]+=len*aa[t];B[t]+=len*bb[t];}}}
U total=0;unsigned __int128 moments[3]={};int minimum=Q;for(int t=0;t<Q;++t){U z=A[t]+(Q-1)*B[t],zr=A[Q-1-t]+(Q-1)*B[Q-1-t];U count=z+zr;if(count){std::cout<<t<<":"<<count<<" ";if(t>0&&t<minimum)minimum=t;}total+=count;for(int j=1;j<=3;++j){if(t>=j){unsigned __int128 a=count;for(int h=0;h<j;++h)a*=t-h;moments[j-1]+=a;}}}std::cout<<"\nn="<<n<<" orbits="<<orbits.size()<<" normalized_records="<<(2*U(orbits.size())*(U(1)<<k))<<" total="<<total<<" min="<<minimum<<"\n";for(int i=0;i<=n;++i)if(ranks[i])std::cout<<"rank "<<i<<" count "<<ranks[i]<<"\n";assert(total==(U(1)<<(1+n*(n-1))));for(int j=1;j<=3;++j){unsigned __int128 expected=total>>j;for(int h=0;h<j;++h)expected*=Q-1-h;assert(moments[j-1]==expected);}assert(minimum==target);assert(A[0]+(Q-1)*B[0]==1);}
