// Uniform finite signs via prefix bounds on (k-1)-coordinate sampled capacities.
#define main phase_main
#include "prism_scalable.cpp"
#undef main
struct Certificate {
 int k,r;std::vector<Key>K;std::vector<std::vector<int>>idx;std::vector<std::vector<ll>>bin;
 std::vector<std::vector<ll>>f;std::vector<std::vector<I>>b;std::vector<I>L;
 uint64_t nodes=0,branches=0,leaves=0,tests=0;std::vector<int> cap;
 Certificate(int k0):k(k0),r(k-1),K(keys(k)),idx(k,std::vector<int>(k,-1)),bin(r+1,std::vector<ll>(r+1)),f(r+1,std::vector<ll>(K.size())),b((r+1)*(k+1),std::vector<I>(K.size())),L(K.size()),cap(r){
  for(int i=0;i<int(K.size());++i)idx[k-K[i].first][K[i].second]=i;
  for(int p=0;p<=r;++p)for(int j=0;j<=p;++j)bin[p][j]=choose(p,j);
 }
 void prepare(const std::vector<std::pair<ll,ll>>&Q){
  ll S=1;for(int j=0;j<=r;++j)S=std::lcm(S,bin[r][j]);req(S>0&&S<(1LL<<40),"scale");
  for(int i=0;i<int(K.size());++i){int j=K[i].second;L[i]=I((j%2?-1:1)*Q[i].first-Q[i].second)*(S/bin[r][j]);}
  // Precompute minima over all possible capacity sums of q additional indices.
  for(int p=0;p<r;++p){int rem=r-p;for(int lo=1;lo<=k;++lo){auto&v=b[p*(k+1)+lo];for(int i=0;i<int(K.size());++i){auto[a,j]=K[i];int s=k-a;I x=L[i];for(int q=1;q<=rem&&s+q*lo<k;++q){I z=0;for(int t=q*lo;s+t<k;++t)z=std::min(z,L[idx[s+t][j+q]]);x+=I(bin[rem][q])*z;}v[i]=x;}}}
  std::fill(f[0].begin(),f[0].end(),0);f[0][0]=1;
 }
 bool visit(int p,int lo){++nodes;++tests;
  if(p==r){I z=0;for(int i=0;i<int(K.size());++i)z+=I(f[p][i])*L[i];++leaves;if(z<=0){std::cerr<<"profile:";for(int x:cap)std::cerr<<' '<<x;std::cerr<<std::endl;return false;}return true;}
  I z=0;const auto&v=b[p*(k+1)+lo];for(int i=0;i<int(K.size());++i)if(f[p][i])z+=I(f[p][i])*v[i];if(z>0){++branches;return true;}
  // All capacities >=ceil(k/2) are affine counts; at first high coordinate,
  // it suffices to set every remaining coordinate to a single high value.
  int h=(k+1)/2;
  for(int c=lo;c<h;++c){cap[p]=c;auto&g=f[p+1];g=f[p];for(int i=0;i<int(K.size());++i){auto[a,j]=K[i];int s=k-a;if(s>=c&&j>=1&&idx[s-c][j-1]>=0)g[i]+=f[p][idx[s-c][j-1]];}if(!visit(p+1,c))return false;}
  for(int c=std::max(lo,h);c<=k;++c){I y=0;for(int i=0;i<int(K.size());++i)if(f[p][i]){auto[a,j]=K[i];int s=k-a;I x=L[i];if(s+c<k)x+=I(r-p)*L[idx[s+c][j+1]];y+=I(f[p][i])*x;}++tests;++leaves;if(y<=0){std::cerr<<"vertex profile prefix:";for(int i=0;i<p;++i)std::cerr<<' '<<cap[i];std::cerr<<" remaining "<<(r-p)<<" copies of "<<c<<std::endl;return false;}}
  return true;
 }
};
int main(int argc,char**argv){req(argc==4,"usage k first last");int k=std::stoi(argv[1]),first=std::stoi(argv[2]),last=std::stoi(argv[3]);req(k>=3&&k<=MAX&&first>=2*k&&first<=last&&last<=20000,"range");Certificate C(k);const auto&K=C.K;const long double pi=acosl(-1.0L);Z Y=powui(DEN,k);uint64_t ns=0,quick=0;
 for(int n=first;n<=last;++n){int d=(k-1)*n/k;std::vector<Z> bin(k);for(int j=0;j<k;++j)bin[j]=chooseZ(n,j);long prev=0;
  for(int l=1;l<d;++l){long double phi=l*pi/n;ll p=llroundl(DEN*sinl(phi)/sinl(phi+pi/k));req(p>prev,"samples unordered");prev=p;Z X=powui(p,k);std::array<Ball,MAX+1>A;for(int a=1;a<=k;++a)A[a]=section_power(X,Y,a,n);
   std::vector<Ball>V;int e=std::numeric_limits<int>::min();for(auto[a,j]:K){Ball b=section(A[a],X,Y,j,bin[j]);if(l%2)b.m[0]=-b.m[0];V.push_back(b);e=std::max(e,b.e);}std::vector<std::pair<ll,ll>>Q;for(auto&b:V)Q.push_back(align(b,e));
   std::vector<I> lb(k,0);for(int i=1;i<int(K.size());++i){int j=K[i].second;I v=I(j%2?-1:1)*Q[i].first-Q[i].second;lb[j]=std::min(lb[j],v);}I lower=I(Q[0].first)-Q[0].second;for(int j=1;j<k;++j)lower+=lb[j];
   ++ns;if(lower>0){++quick;continue;}C.prepare(Q);if(!C.visit(0,1)){std::cerr<<"FAIL k="<<k<<" n="<<n<<" l="<<l<<" p="<<p<<std::endl;return 1;}
  }
  if(n%20==0||n==last)std::cout<<"through "<<n<<" samples="<<ns<<" quick="<<quick<<" nodes="<<C.nodes<<" tests="<<C.tests<<" leaves="<<C.leaves<<std::endl;
 }
 std::cout<<"PASS k="<<k<<" n="<<first<<".."<<last<<" samples="<<ns<<" quick="<<quick<<" nodes="<<C.nodes<<" tests="<<C.tests<<" leaves="<<C.leaves<<" branches="<<C.branches<<std::endl;
}
