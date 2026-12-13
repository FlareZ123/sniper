// Exact small-dimension certificate with precomputed phase-sign lower bounds.
// Branch bounds certify entire sorted-capacity families; no dependency on smaller slice results.
#define main phase_main
#include "prism_scalable.cpp"
#undef main
using Vec=std::vector<Z>;
void trim(Vec &v){while(!v.empty()&&v.back()==0)v.pop_back();}
void prim(Vec&v){trim(v);Z g=0;for(auto&x:v){mpz_gcd(g.get_mpz_t(),g.get_mpz_t(),x.get_mpz_t());if(g==1)return;}if(g>1)for(auto&x:v)x/=g;}
Vec sturm_next(Vec a,const Vec&b){Z q=abs(b.back());int s=sgn(b.back());while(a.size()>=b.size()){int t=int(a.size()-b.size());Z p=s*a.back();for(auto&x:a)x*=q;for(int i=0;i<int(b.size());++i)a[i+t]-=p*b[i];trim(a);}for(auto&x:a)x=-x;prim(a);return a;}
int roots(Vec a){trim(a);if(a.size()==1)return 0;Vec b(a.size()-1);for(int i=1;i<int(a.size());++i)b[i-1]=i*a[i];prim(b);int prev0=0,prevm=0,v0=0,vm=0;auto visit=[&](const Vec&p){int x=sgn(p.front()),y=sgn(p.back())*((p.size()%2)?1:-1);if(x){if(prev0&&prev0!=x)++v0;prev0=x;}if(y){if(prevm&&prevm!=y)++vm;prevm=y;}};visit(a);visit(b);while(true){Vec c=sturm_next(a,b);if(c.empty())break;visit(c);a=std::move(b);b=std::move(c);}return vm-v0;}
struct Test {
 int k,n;std::vector<Key>K;std::vector<int> cap;std::vector<std::vector<std::vector<ll>>> f;
 std::vector<std::vector<ll>> lowers;std::vector<bool> universal;
 std::vector<Vec> sections;uint64_t total=0,excluded=0,phase=0,sturm=0,signs=0,branch=0,nodes=0;
 std::vector<std::vector<std::vector<std::vector<I>>>> bounds;
 std::vector<std::vector<ll>> bin;
 std::vector<std::vector<int>> keyIndex;
 Test(int K0,int N0):k(K0),n(N0),K(keys(k)),cap(n),f(n+1,std::vector<std::vector<ll>>(k,std::vector<ll>(k))) {
  f[0][0][0]=1;const long double pi=acosl(-1.0L);Z Y=powui(DEN,k);ll prev=0;
  int maxd=n-(n>k?2:1);
  for(int l=1;l<maxd;++l){long double phi=l*pi/n;ll p=llroundl(DEN*sinl(phi)/sinl(phi+pi/k));req(p>prev,"samples unordered");prev=p;Z X=powui(p,k);std::array<Ball,MAX+1>A;for(int a=1;a<=k;++a)A[a]=section_power(X,Y,a,n);
   std::vector<Ball>V;int e=std::numeric_limits<int>::min();for(auto[a,j]:K){Ball b=section(A[a],X,Y,j,Z(1));if((l+j)%2)b.m[0]=-b.m[0];V.push_back(b);e=std::max(e,b.e);}
   std::vector<ll> L;for(auto&b:V){auto[c,r]=align(b,e);L.push_back(c-r);}lowers.push_back(L);
   std::vector<ll> low(k,0);for(int i=1;i<int(K.size());++i)low[K[i].second]=std::min(low[K[i].second],L[i]);I lb=L[0];for(int j=1;j<k;++j)lb+=I(choose(n,j))*low[j];universal.push_back(lb>0);
  }
  bin.assign(n+1,std::vector<ll>(n+1));for(int m=0;m<=n;++m)for(int j=0;j<=m;++j)bin[m][j]=choose(m,j);
  keyIndex.assign(k,std::vector<int>(k,-1));for(int i=0;i<int(K.size());++i)keyIndex[k-K[i].first][K[i].second]=i;
  bounds.resize(n+1);
  for(int p=0;p<n;++p){int r=n-p;bounds[p].resize(k+1);for(int lo=1;lo<=k;++lo){bounds[p][lo].resize(lowers.size());
   for(int l=0;l<int(lowers.size());++l){if(universal[l])continue;auto&b=bounds[p][lo][l];b.resize(K.size());const auto&L=lowers[l];
    for(int i=0;i<int(K.size());++i){auto[a,j]=K[i];int s=k-a;I v=L[i];for(int q=1;q<=r&&s+q*lo<k;++q){ll z=0;for(int t=q*lo;s+t<k;++t){int h=keyIndex[s+t][j+q];req(h>=0,"completion type");z=std::min(z,L[h]);}v+=I(bin[r][q])*z;}b[i]=v;}
   }
  }}
  std::vector<Vec> A(k+1);for(int a=1;a<=k;++a){Vec g(1,Z(1));for(int m=0;m<n;++m){Vec h(g.size()+a-1);for(int i=0;i<int(g.size());++i)for(int j=0;j<a;++j)h[i+j]+=g[i];g.swap(h);}A[a]=std::move(g);}
  for(auto[a,j]:K){Vec T(n);for(int m=0;m<n;++m){int t=a*m-j;if(t>=0&&t<int(A[a].size()))T[m]=A[a][t];}sections.push_back(std::move(T));}
 }
 void leaf(int sum){++total;if(sum<=k){++excluded;return;}int d=n-std::max({(n+k-1)/k,(n+sum-k-1)/(sum-k),cap[0]==1?2:1});req(d>=0,"degree");if(d==0){++phase;return;}
  std::vector<std::pair<int,ll>> sparse;for(int i=0;i<int(K.size());++i){auto[a,j]=K[i];ll z=f[n][k-a][j];if(z)sparse.emplace_back(i,z);}
  bool ok=true;for(int l=1;l<d;++l){if(universal[l-1])continue;I lb=0;const auto&L=lowers[l-1];for(auto[i,z]:sparse)lb+=I(z)*L[i];++signs;if(lb<=0){ok=false;break;}}
  if(ok){++phase;return;}
  Vec h(n);for(auto[i,z]:sparse){ll w=K[i].second%2?-z:z;req(w>=LONG_MIN&&w<=LONG_MAX,"weight");for(int m=0;m<n;++m)h[m]+=sections[i][m]*long(w);}
  trim(h);req(!h.empty()&&h[0]==1&&int(h.size())==d+1,"degree check");for(auto&x:h)req(x>=0,"coefficients");if(roots(h)!=d){std::cerr<<"FAIL k="<<k<<" n="<<n<<" caps=";for(int c:cap)std::cerr<<c<<",";std::cerr<<std::endl;throw std::runtime_error("Sturm");}++sturm;
 }
 bool certify(int p,int lo,int sum){int r=n-p;if(sum+r*k<=k){ll cnt=choose(r+k-lo,r);total+=cnt;excluded+=cnt;return true;}int d=n-((n>k||(p>0&&cap[0]==1))?2:1);
  // Include all completions only when admissible (boundary and empty handled separately).
  if(sum+r*lo<=k)return false;
  std::vector<std::pair<int,ll>> sparse;for(int i=0;i<int(K.size());++i){auto[a,j]=K[i];ll z=f[p][k-a][j];if(z)sparse.emplace_back(i,z);}
  for(int l=1;l<d;++l){if(universal[l-1])continue;I lb=0;const auto&b=bounds[p][lo][l-1];for(auto[i,z]:sparse)lb+=I(z)*b[i];++signs;if(lb<=0)return false;}
  ll cnt=choose(r+k-lo,r);total+=cnt;phase+=cnt;branch+=cnt;return true;
 }
 void run(int p,int lo,int sum){++nodes;if(p==n){leaf(sum);return;}if(certify(p,lo,sum))return;for(int c=lo;c<=k;++c){cap[p]=c;auto& g=f[p+1];g=f[p];for(int s=c;s<k;++s)for(int j=1;j<=s;++j)g[s][j]+=f[p][s-c][j-1];run(p+1,c,sum+c);}}
};
int main(int argc,char**argv){req(argc==4,"usage k first last");int k=std::stoi(argv[1]),a=std::stoi(argv[2]),b=std::stoi(argv[3]);req(k>=3&&k<=MAX&&a>=2&&a<=b&&b<2*k,"range");uint64_t T=0,E=0,P=0,S=0,C=0,B=0,N=0;for(int n=a;n<=b;++n){Test x(k,n);x.run(0,1,0);T+=x.total;E+=x.excluded;P+=x.phase;S+=x.sturm;C+=x.signs;B+=x.branch;N+=x.nodes;req(x.total==x.excluded+x.phase+x.sturm,"partition");req(x.total==uint64_t(choose(n+k-1,n)),"profile count");std::cout<<"k="<<k<<" n="<<n<<" all="<<x.total<<" empty/point="<<x.excluded<<" phase="<<x.phase<<" sturm="<<x.sturm<<" branch profiles="<<x.branch<<" nodes="<<x.nodes<<" exact tests="<<x.signs<<std::endl;}std::cout<<"PASS k="<<k<<" n="<<a<<".."<<b<<" all="<<T<<" empty/point="<<E<<" phase="<<P<<" sturm="<<S<<" branch profiles="<<B<<" nodes="<<N<<" exact tests="<<C<<std::endl;}
