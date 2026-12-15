#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <functional>
#include <iostream>
#include <set>
#include <vector>
using namespace std;
using V=vector<int>;
using S=set<V>;
S words(int n,int k){
  S out;
  V v(k,0);
  function<void(int,int,int)> dfs=[&](int i,int first,int last){
    if(i==n){if(last!=first) out.insert(v); return;}
    for(int j=0;j<k;j++) if(j!=last && (i!=n-1 || j!=first)){
      int s=(i%2)?-1:1; v[j]+=s; dfs(i+1,i==0?j:first,j); v[j]-=s;
    }
  };
  dfs(0,-1,-1);return out;
}
S words_dp(int n,int k){
  S out;
  for(int first=0;first<k;first++){
    vector<S> states(k); V zero(k);zero[first]=1;states[first].insert(zero);
    for(int i=1;i<n;i++){
      vector<S> next(k);
      for(int last=0;last<k;last++) for(const V& v:states[last])
        for(int j=0;j<k;j++) if(j!=last && (i!=n-1 || j!=first)){
          V w=v;w[j]+=(i%2)?-1:1;next[j].insert(w);
        }
      states.swap(next);
    }
    for(auto& s:states)out.insert(s.begin(),s.end());
  }
  return out;
}
bool predicted(const V& c,int n){
  int k=c.size(),m=n/2,T=0,sum=0,small1=0,small2=0,small3=0,cap=0;
  for(int x:c){sum+=x;T+=max(0,-x);if(abs(x)>m)return false;cap+=(m-abs(x))/2;}
  if(sum!=n%2||T>m)return false;
  int r=m-T;
  if(n%2)return cap>=r;
  if(r==0)return true;
  for(int x:c){small1+=abs(x)<=T-1;small2+=abs(x)<=T-2;small3+=abs(x)<=T-3;}
  if(r==1)return small2>0;
  if(r==2)return small3>0||small1>=2;
  if(T>0)return true;
  return m!=4||k>=4;
}
S formula(int n,int k){
  V c(k);S out;int m=n/2;
  function<void(int,int,int,int)> gen=[&](int i,int sum,int pos,int neg){
    if(i==k){if(predicted(c,n))out.insert(c);return;}
    for(int x=-min(m,m-neg);x<=min(m,m+n%2-pos);x++){
      if(i==k-1&&sum+x!=n%2)continue;
      c[i]=x;gen(i+1,sum+x,pos+max(x,0),neg+max(-x,0));
    }
  };
  gen(0,0,0,0);return out;
}
bool prime(int p){if(p<2)return false;for(int d=2;d*d<=p;d++)if(p%d==0)return false;return true;}
void finite_field(int n,int k){
  S spec=words(n,k);int bound=1;for(int i=1;i<k;i++)bound*=n;
  uint64_t cases=0;int tested=0,minmargin=100000;
  for(int p=k;p<=bound;p++)if(prime(p)){
    tested++;vector<int> b(k);b[0]=0;b[1]=1;int goal=min(p,n*(k-2)+(n%2?-2:1));vector<int> marks(p,-1);int idx=0;
    function<void(int,int)> gen=[&](int i,int lo){
      if(i==k){int card=0;for(auto& c:spec){int a=0;for(int j=0;j<k;j++)a+=c[j]*b[j];a=(a%p+p)%p;if(marks[a]!=idx){marks[a]=idx;card++;}}idx++;cases++;minmargin=min(minmargin,card-goal);assert(card>=goal);return;}
      for(int a=lo;a<=p-(k-i);a++){b[i]=a;gen(i+1,a+1);}
    };
    gen(2,2);
  }
  cout<<"field n="<<n<<" k="<<k<<" bound="<<bound<<" vectors="<<spec.size()<<" primes="<<tested<<" sets="<<cases<<" min_margin="<<minmargin<<'\n';
}
int main(){
  for(int k=3;k<=5;k++)for(int n=2;n<=(k==5?11:17);n++){
    S a=words_dp(n,k),b=formula(n,k);assert(a==b);
    if(n<=8)assert(a==words(n,k));
    cout<<"counts n="<<n<<" k="<<k<<" vectors="<<a.size()<<'\n';
  }
  for(auto [n,k]: vector<pair<int,int>>{{4,3},{4,4},{5,3},{6,3},{6,4},{8,3}})finite_field(n,k);
}
