#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <vector>
using namespace std;
using I=int64_t;using W=__int128_t;
using V=array<I,3>;
V add(V a,V b){for(int i=0;i<3;i++)a[i]+=b[i];return a;}
V sub(V a,V b){for(int i=0;i<3;i++)a[i]-=b[i];return a;}
V mul(I a,V b){for(auto &x:b)x*=a;return b;}
I dot(V a,V b){return a[0]*b[0]+a[1]*b[1]+a[2]*b[2];}
V cross(V a,V b){return {a[1]*b[2]-a[2]*b[1],a[2]*b[0]-a[0]*b[2],a[0]*b[1]-a[1]*b[0]};}
I det(V a,V b,V c){return dot(a,cross(b,c));}
vector<V> N;
struct Triple{int i,j,k;V a,b,c;I d;};
vector<Triple> T;
I D,S;
void init(){
 for(int i=0;i<3;i++)for(int j=i+1;j<3;j++)for(I a:{-1,1})for(I b:{-1,1}){V n={0,0,0};n[i]=a;n[j]=b;N.push_back(n);}
 for(int i=0;i<12;i++)for(int j=i+1;j<12;j++)for(int k=j+1;k<12;k++){
  I d=det(N[i],N[j],N[k]);if(d){assert(abs(d)==2);T.push_back({i,j,k,cross(N[j],N[k]),cross(N[k],N[i]),cross(N[i],N[j]),d});}
 }
}
I area2(V a,V b,V c,int i,int j){return (b[i]-a[i])*(c[j]-a[j])-(b[j]-a[j])*(c[i]-a[i]);}
// Returns 6*S^3 times Vol(Voronoi cell intersect translate), c is D times shift.
I vol(V c){
 array<I,12> h{};for(int i=0;i<12;i++){h[i]=4*D-2*abs(dot(N[i],c));if(h[i]<=0)return 0;}
 vector<V> verts;verts.reserve(32);
 for(auto t:T){V v=add(add(mul(h[t.i],t.a),mul(h[t.j],t.b)),mul(h[t.k],t.c));for(auto& x:v){assert(x%t.d==0);x/=t.d;}
  bool ok=true;for(int i=0;i<12;i++)if(dot(N[i],v)>h[i]){ok=false;break;}if(ok)verts.push_back(v);
 }
 sort(verts.begin(),verts.end());verts.erase(unique(verts.begin(),verts.end()),verts.end());
 I result=0;
 for(int k=0;k<12;k++){
  vector<V> v;for(auto p:verts)if(dot(N[k],p)==h[k])v.push_back(p);if(v.size()<3)continue;
  int drop=0;while(N[k][drop]==0)drop++;int i=(drop+1)%3,j=(drop+2)%3;
  sort(v.begin(),v.end(),[&](V a,V b){return a[i]!=b[i]?a[i]<b[i]:a[j]<b[j];});
  vector<V> hull;for(auto p:v){while(hull.size()>=2&&area2(hull[hull.size()-2],hull.back(),p,i,j)<=0)hull.pop_back();hull.push_back(p);}size_t low=hull.size();
  for(int z=int(v.size())-2;z>=0;z--){auto p=v[z];while(hull.size()>low&&area2(hull[hull.size()-2],hull.back(),p,i,j)<=0)hull.pop_back();hull.push_back(p);}
  hull.pop_back();for(size_t z=1;z+1<hull.size();z++)result+=abs(det(hull[0],hull[z],hull[z+1]));
 }
 return result;
}
void print(W x){if(x<0){cout<<'-';x=-x;}if(x>=10)print(x/10);cout<<char('0'+x%10);}
int main(){
 int n;cin>>n>>D;S=4*D;assert(D>0&&D<=16384&&n>0);init();I den=12*S*S*S;assert(vol({0,0,0})==den);
 vector<V>A;for(int i=0;i<3;i++)for(I a:{-2,2}){V v={0,0,0};v[i]=a;A.push_back(v);}
 for(int i=0;i<3;i++)for(I a:{-2,2})for(I b:{-1,1})for(I c:{-1,1}){V v;v[i]=a;v[(i+1)%3]=b;v[(i+2)%3]=c;A.push_back(v);}assert(A.size()==30);
 map<V,int> mult;for(int t=0;t<n;t++){V v;cin>>v[0]>>v[1]>>v[2];assert(cin&&dot(v,v)<=2*D*D);for(auto&x:v)x=abs(x);sort(v.begin(),v.end());mult[v]++;}
 W sum=0,p0=0,p2=0;
 for(auto [d,count]:mult){I z=vol(d),q=0;for(auto a:A)q+=vol(sub(mul(D,a),d));assert(z>=0&&q>=0&&z+q<=den);p0+=W(count)*z;p2+=W(count)*q;sum+=W(count)*(den+q-z);}
 cout<<"samples "<<n<<" unique "<<mult.size()<<" D "<<D<<"\n";
 cout<<"p0 numerator ";print(p0);cout<<"\np2 numerator ";print(p2);cout<<"\nmean numerator ";print(sum);cout<<"\ndenominator ";print(W(n)*den);cout<<"\n";
 cout<<"mean "<<(long double)sum/((long double)n*den)<<"\n";
}
