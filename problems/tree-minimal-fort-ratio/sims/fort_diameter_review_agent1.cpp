// Independent diameter>=5 maximum via a split edge with two height>=2 sides.
#include <algorithm>
#include <array>
#include <cassert>
#include <iostream>
#include <string>
#include <vector>
using namespace std;
using U=unsigned __int128; using V=array<U,4>;
U add(U a,U b){U c=a+b; if(c<a)throw overflow_error("addition");return c;}
U mul(U a,U b){if(b&&a>~U(0)/b)throw overflow_error("multiplication");return a*b;}
string str(U x){if(!x)return "0";string s;while(x){s+=char('0'+x%10);x/=10;}reverse(s.begin(),s.end());return s;}
vector<V> prune(vector<V> a){sort(a.begin(),a.end(),greater<V>());a.erase(unique(a.begin(),a.end()),a.end());vector<V> ans;for(auto v:a){bool bad=false;for(auto u:ans){if(u[1]>=v[1]&&u[2]>=v[2]&&u[3]>=v[3]){bad=true;break;}}if(!bad)ans.push_back(v);}return ans;}
V combine(V f,V t){return {mul(f[0],t[2]),add(mul(f[1],t[2]),mul(f[0],t[1])),add(f[2],t[0]),add(add(f[3],t[3]),mul(f[2],t[0]))};}
V one(V x){return {x[2],x[1],x[0],x[3]};}
V root(V x){return {add(x[0],x[1]),x[0],x[2],x[3]};}
U glue(V a,V b){return add(add(add(mul(a[0],b[2]),mul(a[1],b[1])),mul(a[2],b[0])),add(a[3],b[3]));}
int main(){const int N=81;vector<vector<V>>F(N+1),R(N+1),H(N+1);F[0]={{1,0,0,0}};
 for(int n=1;n<=N;n++){
  // Unrestricted rooted trees.
  for(V f:F[n-1])R[n].push_back(root(f));R[n]=prune(move(R[n]));
  // Height>=2 exactly when some child subtree has >=2 vertices.
  // Every replaced marked child has the same size, so the class is preserved.
  if(n<=N-3){vector<V> ans;for(int i=2;i<n;i++){
   auto t=ans;for(V a:R[i])for(V b:F[n-1-i])t.push_back(root(combine(b,a)));ans=prune(move(t));
  }H[n]=move(ans);}
  // A length-five path has a central edge with height>=2 on both sides;
  // the converse holds by concatenating the two disjoint paths and edge.
  U best=0,best5=0;for(V x:R[n])best=max(best,add(x[0],x[3]));
  for(int i=3;i<=n/2;i++)for(V a:H[i])for(V b:H[n-i])best5=max(best5,glue(a,b));
  U expected=0;if(n==1||n==2||n==3)expected=1;else if(n<=18)expected=U(n-1)*(n-2)/2;else if(n==22)expected=348;else if(n<=76||n>=80){int k=(n+3)/5,a=5*k-(n-1);expected=1;for(int j=0;j<k;j++)expected=mul(expected,j<a?3:4);expected+=3*a+6*(k-a);}else{U a=1,b=1,c=1;for(int j=4;j<=n;j++){U d=add(a,b);a=b;b=c;c=d;}expected=c;}
  assert(best==expected);if(n>=4&&(n<=76||n>=80))assert(best5<best);
  // Any multi-tree forest has one child <=n/2; singleton handled separately.
  vector<V> ans;for(int i=1;i<=n/2;i++){
   auto t=ans;for(V a:R[i])for(V b:F[n-i])t.push_back(combine(b,a));ans=prune(move(t));
  }
  for(V a:R[n])ans.push_back(one(a));F[n]=prune(move(ans));
  cout<<n<<","<<str(best)<<","<<str(best5)<<","<<H[n].size()<<endl;
 }
}
