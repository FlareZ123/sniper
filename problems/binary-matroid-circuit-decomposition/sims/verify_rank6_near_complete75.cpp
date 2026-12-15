// Independent exhaustive verifier of the rank-six finite certificate.
// Does not use generator, Gaussian elimination, or forced-last enumeration.
#include <array>
#include <cstdint>
#include <iostream>
#include <sstream>
#include <stdexcept>
#include <string>
#include <unordered_set>
#include <vector>
using U=uint64_t;
static constexpr U FULL=~U(1);
static U bit(int v){return U(1)<<v;}
static int pop(U s){return __builtin_popcountll(s);}
static int sx(U s){int z=0;for(int v=1;v<64;++v)if(s&bit(v))z^=v;return z;}
// Check the literal definition: whole block sums to zero, no proper nonempty
// subblock does. This is intentionally independent of the generator's rank test.
static bool is_circuit(U s){
  int n=pop(s);if((s&1)||n<3||n>7||sx(s))return false;
  std::array<int,7> vals{};int j=0;for(int v=1;v<64;++v)if(s&bit(v))vals[j++]=v;
  std::array<int,128> sums{};for(unsigned mask=1;mask<(1U<<n)-1;++mask){unsigned b=__builtin_ctz(mask);sums[mask]=sums[mask&(mask-1)]^vals[b];if(!sums[mask])return false;}
  return true;
}
static U basis(int t){U b=0;for(int i=0;i<t;++i)b|=bit(1<<i);return b;}
static int normalized_rank(U h){
  if(!h)return 0;
  for(int t=2;t<=6;++t){U limit=t==6?~U(0):(bit(1<<t)-1);if(!(h&~limit)&&(h&basis(t))==basis(t))return t;}
  throw std::runtime_error("not a normalized hole set");
}
static void insert_orbit(U h,int t,int i,int unused,std::array<int,6>&p,std::unordered_set<U>&covered){
  if(i==t){U image=0;for(int v=1;v<(1<<t);++v)if(h&bit(v)){int y=0;for(int j=0;j<t;++j)if(v>>j&1)y|=1<<p[j];image|=bit(y);}covered.insert(image);return;}
  for(int j=0;j<t;++j)if(unused>>j&1){p[i]=j;insert_orbit(h,t,i+1,unused^(1<<j),p,covered);}
}
static uint64_t count_all(int t,const std::vector<int>&a,int i,int left,int z,U h,const std::unordered_set<U>&covered){
  // Enumerate all subsets of size <= 12-t; unlike generator, do not solve for final vector.
  uint64_t count=0;if(z==0){if(!covered.count(h))throw std::runtime_error("uncovered normalized zero-sum hole set: "+std::to_string(h));count=1;}
  if(!left)return count;
  for(int j=i;j<int(a.size());++j)count+=count_all(t,a,j+1,left-1,z^a[j],h|bit(a[j]),covered);
  return count;
}
static void check_greedy(){
  // Eulerian sizes 1 and 2 are impossible. A longest circuit is at least
  // 3, 4, 5, 6, 7 at thresholds 3,12,15,19,33 respectively.
  std::array<int,51> d{};
  for(int n=3;n<=50;++n){int l=n>=33?7:n>=19?6:n>=15?5:n>=12?4:3;bool has=false;
    for(int k=l;k<=7&&k<=n;++k){int m=n-k;if(m==1||m==2)continue;has=true;d[n]=std::max(d[n],1+d[m]);}
    if(!has||d[n]>9)throw std::runtime_error("greedy bound failed");
  }
  std::cout<<"greedy exact upper bounds through size 50: ";for(int n=3;n<=50;++n)std::cout<<d[n]<<(n==50?'\n':',');
}
int main(){
  std::array<std::unordered_set<U>,7> covered,seen;std::array<uint64_t,7> records{};std::string line;
  while(std::getline(std::cin,line)){
    if(line.empty())continue;std::istringstream in(line);U h=0;if(!(in>>std::hex>>h))throw std::runtime_error("invalid hole mask");
    if((h&1)||pop(h)>12||sx(h))throw std::runtime_error("invalid holes");int t=normalized_rank(h);
    if(!seen[t].insert(h).second)throw std::runtime_error("duplicate record");
    U union_mask=0,c=0;int parts=0;while(in>>std::hex>>c){if(!is_circuit(c)||(union_mask&c))throw std::runtime_error("invalid circuit");union_mask|=c;++parts;}
    if(!in.eof()||parts!=9||union_mask!=(FULL^h))throw std::runtime_error("wrong certificate partition");
    if(t==0)covered[t].insert(0);else{std::array<int,6> p{};insert_orbit(h,t,0,(1<<t)-1,p,covered[t]);}++records[t];
  }
  if(records[0]!=1||covered[0].size()!=1)throw std::runtime_error("complete geometry absent");
  uint64_t total=1,reps=1;
  for(int t=2;t<=6;++t){U b=basis(t);std::vector<int>a;for(int v=1;v<(1<<t);++v)if(!(b&bit(v)))a.push_back(v);
    uint64_t n=count_all(t,a,0,12-t,(1<<t)-1,b,covered[t]);if(n!=covered[t].size())throw std::runtime_error("extra normalized hole orbit");
    total+=n;reps+=records[t];std::cout<<"rank="<<t<<" normalized="<<n<<" witnesses="<<records[t]<<'\n';
  }
  std::cout<<"TOTAL normalized="<<total<<" witnesses="<<reps<<" PASS\n";check_greedy();
}
