// Independent direct pattern certificate for A94's 26 odd-quotient rows.
// Does not use the max-plus DP or its subgroup-generation recursion.
// C++17: g++ -O3 OddFibersReview41.cpp -o odd_review; ./odd_review < rows26.txt
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
using I=int; using L=long long;
I F(I m){return 1+(m+1)*(m+1)/4;}
I origin_cap(I m,I index){I a=0;assert(index<F(m));while(index*F(a+1)<F(m))++a;return a;}
struct Group {
  vector<I> rad; I n; vector<vector<I>> add; vector<I> neg;
  explicit Group(vector<I> d):rad(d),n(accumulate(rad.begin(),rad.end(),1,multiplies<I>())),add(n,vector<I>(n)),neg(n){
    for(I i=0;i<n;++i)for(I j=0;j<n;++j){I x=i,y=j,w=1,r=0;for(I p:rad){r+=w*((x%p+y%p)%p);x/=p;y/=p;w*=p;}add[i][j]=r;if(!r)neg[i]=j;}
  }
  vector<unsigned> proper_subgroups()const{
    vector<unsigned> out;
    for(unsigned s=1;s<(1u<<n)-1;s+=2){bool ok=true;for(I i=0;i<n&&ok;++i)if(s>>i&1)for(I j=0;j<n;++j)if((s>>j&1)&&!(s>>add[i][j]&1)){ok=false;break;}if(ok)out.push_back(s);}
    return out;
  }
};
// Compute the restricted-sum minima by explicitly walking all submasks,
// rather than the author's descending-cardinality support DP.
array<array<I,10>,10> nine_table(){
  array<array<I,10>,10> out;for(auto& r:out)r.fill(10);
  for(Group H:{Group({9}),Group({3,3})}){
    array<I,512> sum{};for(unsigned s=1;s<512;++s){I i=__builtin_ctz(s);sum[s]=H.add[i][sum[s&(s-1)]];}
    for(unsigned s=0;s<512;++s){array<unsigned,10> support{};unsigned t=s;do{support[__builtin_popcount(t)]|=1u<<sum[t];if(!t)break;t=(t-1)&s;}while(true);
      I n=__builtin_popcount(s);for(I j=0;j<=n;++j)out[n][j]=min(out[n][j],__builtin_popcount(support[j]));}
  }return out;
}
const auto small=nine_table();
struct Pattern{I len;array<I,9> t;I support;};
struct Test {
  I m,q,u,b,p,k,n; Group R; array<I,9> occ{};
  vector<pair<I,I>> pairs;vector<pair<unsigned,I>> caps;vector<vector<Pattern>> patterns;L checked=0,rejected=0;
  Test(I m_,I q_,I u_,I b_,I p_,vector<I> mod):m(m_),q(q_),u(u_),b(b_),p(p_),k((b-1)/2),n(m-1),R(mod),patterns(R.n){
    assert(R.n*p==q && R.n<=9);
    for(I i=1;i<R.n;++i)if(i<R.neg[i])pairs.push_back({i,R.neg[i]});
    for(unsigned s:R.proper_subgroups()){I d=__builtin_popcount(s);assert(R.n%d==0);caps.push_back({s,min(p*d-1,origin_cap(m,R.n/d))});}
    array<I,9> t{};pattern_dfs(0,0,0,t);
    // Low cardinality first, then spread over more bins; this ordering
    // is an optimization only. Every admissible selection is retained.
    for(auto& ps:patterns)stable_sort(ps.begin(),ps.end(),[](auto& a,auto& b){if(a.len!=b.len)return a.len<b.len;return a.support>b.support;});
  }
  void pattern_dfs(I i,I len,I sum,array<I,9>& t){
    if(i==R.n){I support=0;for(I x:t)support+=x!=0;patterns[sum].push_back({len,t,support});return;}
    I s=sum;for(I j=0;j<=min(p,k-len);++j){t[i]=j;pattern_dfs(i+1,len+j,s,t);s=R.add[s][i];}t[i]=0;
  }
  bool full(const Pattern& pat)const{
    I w=0,v=0;
    for(I i=0;i<R.n;++i){I t=pat.t[i];if(t>occ[i])return false;if(!t)continue;
      if(p==9){I c=small[occ[i]][t]-1;w+=c;v+=c/3;}else w+=t*(occ[i]-t);
    }
    return w>=p-1&&(p!=9||v>=2);
  }
  void leaf(){
    for(auto [mask,a]:caps){I c=0;for(I i=0;i<R.n;++i)if(mask>>i&1)c+=occ[i];if(c>a){++rejected;return;}}
    ++checked;
    for(I x=0;x<R.n;++x){bool ok=false;for(auto& pat:patterns[x])if(full(pat)){ok=true;break;}if(!ok){cerr<<"FAIL "<<m<<" "<<q<<" "<<u<<" "<<b<<" target "<<x<<" bins ";for(I i=0;i<R.n;++i)cerr<<occ[i]<<" ";cerr<<"\n";abort();}}
  }
  // Enumerate pair sums and signed differences separately. Each ordered
  // pair (l,r) with 0<=l,r<=p appears once; the imbalance cap is exact.
  void occupancy_dfs(I j,I remain,I budget){
    if(remain<0||budget<0||remain>2*p*(I(pairs.size())-j))return;
    if(j==I(pairs.size())){assert(remain==0);leaf();return;}
    auto [x,y]=pairs[j];
    for(I s=max(0,remain-2*p*(I(pairs.size())-j-1));s<=min(2*p,remain);++s){
      I dmax=min({s,2*p-s,budget});for(I d=-dmax;d<=dmax;++d)if((s-d)%2==0){occ[x]=(s+d)/2;occ[y]=(s-d)/2;occupancy_dfs(j+1,remain-s,budget-abs(d));}}
  }
  void run(){for(I i=0;i<=min(p-1,origin_cap(m,R.n));++i){occ[0]=i;occupancy_dfs(0,n-i,u+1);}}
};
I largest_prime(I q){I p=0;for(I d=2;d<=q;++d)while(q%d==0){p=d;q/=d;}return p;}
int main(){I m,M,u,b,a,c;L rows=0,prime=0,nine=0,discard=0;
 while(cin>>m>>M>>u>>b>>a>>c){assert(M%4==0&&a==1&&c==1&&u>0&&M%8==4);I q=M/4,p=q==81?9:largest_prime(q),r=q/p;++rows;
   vector<vector<I>> types={{r}};if(r==9)types.push_back({3,3});
   for(auto rad:types){Test t(m,q,u,b,p,rad);t.run();(p==9?nine:prime)+=t.checked;discard+=t.rejected;cerr<<"PASS "<<m<<" "<<q<<" "<<u<<" "<<b<<" rank "<<rad.size()<<" tested "<<t.checked<<" rejected "<<t.rejected<<"\n";}
 }
 assert(rows==26&&prime==1831979&&nine==1228922);cout<<"PASS 26 odd rows; prime "<<prime<<"; order nine "<<nine<<"; subgroup-cap rejected "<<discard<<"\n";
}
