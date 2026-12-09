// Fixed quartic coefficient census. C++17, Boost multiprecision.
// Arguments n r; print every surviving vector, one per line.
// Necessary conditions only: Zykov, incidence, Fisher-Ryan, FFK,
// degree-square triangle lower bound, and maximum-core clique bound.
#include <bits/stdc++.h>
#include <boost/multiprecision/cpp_int.hpp>
using namespace std; using LL=long long;using B=boost::multiprecision::cpp_int;using V=vector<int>;
int n,r;
LL C(int a,int b){if(b<0||b>a)return 0;LL z=1;for(int i=1;i<=b;i++)z=z*(a-i+1)/i;return z;}
B powi(int a,int b){B x=1;while(b--)x*=a;return x;}
vector<V> nxt,skip;V lo,hi;
void init(){
 lo.resize(r+1);hi.assign(r+1,0);hi[0]=1;
 for(int j=0;j<r;j++){int s=n/r+(j<n%r);for(int k=j+1;k>0;k--)hi[k]+=s*hi[k-1];}
 for(int k=0;k<=r;k++)lo[k]=C(r,k);lo[1]=hi[1]=n;
 vector<vector<unsigned>> sets(r+1);
 function<void(int,int,unsigned,unsigned)> go=[&](int limit,int k,unsigned mask,unsigned col){
  if(mask)sets[k].push_back(mask);
  for(int i=0;i<limit;i++)if(!(col>>(i%r)&1))go(i,k+1,mask|(1u<<i),col|(1u<<(i%r)));
 };go(n,0,0,0);
 nxt.resize(r+1);skip.resize(r+1);
 for(int k=1;k<r;k++){
  auto&s=sets[k];sort(s.begin(),s.end());V f(s.size()+1);
  for(int i=0;i<(int)s.size();i++){
   unsigned mask=s[i],col=0;
   for(unsigned x=mask;x;x&=x-1)col|=1u<<(__builtin_ctz(x)%r);
   int least=__builtin_ctz(mask),cnt=0;
   for(int t=0;t<least;t++)cnt+=!(col>>(t%r)&1);
   f[i+1]=f[i]+cnt;
  }
  assert((int)s.size()==hi[k]);assert(f.back()==hi[k+1]);nxt[k].resize(hi[k]+1);
  int b=0;B A=powi(C(r,k),k+1),D=powi(C(r,k+1),k);
  for(int a=0;a<=hi[k];a++){
   B rhs=powi(a,k+1)*D;
   while(b<f[a]&&LL(k+1)*(b+1)<=LL(n-k)*a&&powi(b+1,k)*A<=rhs)b++;
   nxt[k][a]=b;
  }
 }
 for(int k=1;k+2<=r;++k){skip[k].resize(hi[k]+1);for(int a=0;a<=hi[k];a++)skip[k][a]=nxt[k+1][nxt[k][a]];}
}
vector<V> parity(int p){
 int last=(r-p)/2;vector<V> out;V v(r+1);v[0]=1;v[1]=n;
 vector<pair<LL,LL>> w(last+1);w[0]={1,0};
 for(int j=1;j<=last;j++){auto[a,b]=w[j-1];w[j]={-b,a-3*b};}
 if(last<2)return out;
 function<void(int,LL,LL)> dfs=[&](int j,LL A,LL B){
  if(j==2){
   LL q4=A,q2=3*q4-B;int k2=p+2,k4=p+4;
   if(q4<lo[k4]||q4>hi[k4]||q2<lo[k2]||q2>hi[k2]||q4>skip[k2][q2]||(last>2&&v[p+6]>skip[k4][q4]))return;
   v[k2]=q2;v[k4]=q4;out.push_back(v);return;
  }
  int k=p+2*j,mn=lo[k],mx=hi[k];
  if(j<last){auto it=lower_bound(skip[k].begin(),skip[k].end(),v[k+2]);mn=max(mn,int(it-skip[k].begin()));}
  // Last freely chosen coefficient: both solved values are affine in it.
  if(j==3){
   auto bound=[&](LL x,LL y,LL l,LL h){
    if(!y){if(x<l||x>h)mn=1,mx=0;return;}
    if(y<0)x=-x,y=-y,l=-l,h=-h,swap(l,h);
    auto floor_div=[](LL a,LL b){LL q=a/b;if(a<0&&a%b)q--;return q;};
    mn=max<LL>(mn,-floor_div(x-l,y));mx=min<LL>(mx,floor_div(h-x,y));
   };
   bound(A,w[j].first,lo[p+4],hi[p+4]);
   bound(3*A-B,3*w[j].first-w[j].second,lo[p+2],hi[p+2]);
  }
  for(int a=mn;a<=mx;a++){v[k]=a;dfs(j-1,A+a*w[j].first,B+a*w[j].second);}
 };
 dfs(last,p?n:1,0);return out;
}
bool valid(V const&v){
 for(int k=2;k<=r;k++)if(v[k]<lo[k]||v[k]>hi[k]||v[k]>nxt[k-1][v[k-1]])return false;
 int e=v[2],t=v[3],q=2*e/n,z=2*e%n;
 if(3*t<(n-z)*q*q+z*(q+1)*(q+1)-n*e)return false;
 int m=n-r,s=max<LL>(0,e-C(r,2)-C(m,2));
 if(m){int a=s/m,b=s%m;for(int k=3;k<=r;k++)if(v[k]<C(r,k)+(m-b)*C(a,k-1)+b*C(a+1,k-1))return false;}
 return true;
}
int main(int argc,char**argv){
 assert(argc==3);n=atoi(argv[1]);r=atoi(argv[2]);assert(6<=r&&r<=10&&r<n&&n<=22);
 init();auto E=parity(0),O=parity(1);cerr<<n<<" "<<r<<" parity "<<E.size()<<" "<<O.size()<<endl;
 // Bounding-box tree: every point is in exactly one leaf; queries prune
 // only when one coordinate interval is disjoint.
 struct Node{int a,b,l=-1,h=-1;V mn,mx;};
 vector<int> idx(O.size());iota(idx.begin(),idx.end(),0);vector<Node> tree;
 function<int(int,int)> build=[&](int a,int b){
  int id=tree.size();Node node{a,b,-1,-1,V(r+1,INT_MAX),V(r+1,INT_MIN)};
  for(int i=a;i<b;i++)for(int k=3;k<=r;k+=2){int x=O[idx[i]][k];node.mn[k]=min(node.mn[k],x);node.mx[k]=max(node.mx[k],x);}
  tree.push_back(node);
  if(b-a>32){
   int d=3;double score=-1;
   for(int k=3;k<=r;k+=2){double t=double(node.mx[k]-node.mn[k])/max(1,hi[k]);if(t>score)d=k,score=t;}
   int m=(a+b)/2;
   nth_element(idx.begin()+a,idx.begin()+m,idx.begin()+b,[&](int i,int j){return O[i][d]<O[j][d];});
   int l=build(a,m),h=build(m,b);tree[id].l=l;tree[id].h=h;
  }return id;
 };
 if(O.empty()){cerr<<"count 0\n";return 0;}build(0,O.size());
 LL cnt=0;V lower(r+1),upper(r+1);V *ev=nullptr;
 function<void(int)> query=[&](int id){
  Node&t=tree[id];for(int k=3;k<=r;k+=2)if(t.mx[k]<lower[k]||t.mn[k]>upper[k])return;
  if(t.l>=0){query(t.l);query(t.h);return;}
  for(int i=t.a;i<t.b;i++){
   auto&b=O[idx[i]];bool ok=true;
   for(int k=3;k<=r;k+=2)if(b[k]<lower[k]||b[k]>upper[k]){ok=false;break;}
   if(!ok)continue;V v=*ev;for(int k=3;k<=r;k+=2)v[k]=b[k];
   if(valid(v)){cnt++;for(int x:v)cout<<x<<" ";cout<<"\n";}
  }
 };
 for(auto&a:E){
  int e=a[2],m=n-r,s=max<LL>(0,e-C(r,2)-C(m,2)),u=m?s/m:0,v=m?s%m:0;bool ok=true;
  for(int k=4;k<=r;k+=2)if(a[k]<C(r,k)+(m-v)*C(u,k-1)+v*C(u+1,k-1)){ok=false;break;}
  if(!ok)continue;
  for(int k=3;k<=r;k+=2){
   lower[k]=max<LL>(lo[k],C(r,k)+(m-v)*C(u,k-1)+v*C(u+1,k-1));
   if(k<r){int l=lower_bound(nxt[k].begin(),nxt[k].end(),a[k+1])-nxt[k].begin();lower[k]=max(lower[k],l);}
   upper[k]=nxt[k-1][a[k-1]];
   if(k==3){int q=2*e/n,z=2*e%n;int rhs=(n-z)*q*q+z*(q+1)*(q+1)-n*e;lower[k]=max(lower[k],(rhs+2)/3);}
   if(lower[k]>upper[k]){ok=false;break;}
  }
  if(ok){ev=&a;query(0);}
 }
 cerr<<"count "<<cnt<<endl;
}
