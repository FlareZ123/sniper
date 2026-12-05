#include <bits/stdc++.h>
#include <boost/multiprecision/cpp_int.hpp>
using namespace std; using Z=boost::multiprecision::int256_t;
using Vec=vector<int>;using Col=pair<int,int>;
struct Jet {Z x=0,y=0;};
Jet mul(const Jet&a,const Jet&b){return {a.x*b.x,a.x*b.y+a.y*b.x};}
Jet add(const Jet&a,const Jet&b){return {a.x+b.x,a.y+b.y};}
Jet neg(const Jet&a){return {-a.x,-a.y};}
struct Pat {Vec u,v,k;};
int H;long long np=0,nt=0,nz=0,nb=0;long long binom[80][80];long long fact[20];
vector<Pat> patterns;
void rec(Vec &U,Vec &V,Vec &K,int a,int b,int du,int dv,int t){
 for(int x=0;x<=1;x++)for(int y=0;y<=1;y++)for(int z=max({0,x-a,y-b});z<=min(H-du+x-a,H-dv+y-b);z++){
  int aa=a+z-x,bb=b+z-y;if(t==0&&!x&&!y&&!z)continue;
  if(aa<0||bb<0||du+aa>H||dv+bb>H)continue;
  if(x)U.push_back(t);if(y)V.push_back(t);for(int j=0;j<z;j++)K.push_back(t);
  if(aa==0&&bb==0){if(x||y||z)patterns.push_back({U,V,K});}
  else rec(U,V,K,aa,bb,du+aa,dv+bb,t+1);
  if(x)U.pop_back();if(y)V.pop_back();for(int j=0;j<z;j++)K.pop_back();
 }
}
Jet entry(int u,int k,int l,int n){
 if(u<k||u>k+l||u+n<l)return {};
 long long x=binom[u+n][l]*binom[l][u-k];
 long long twice=l*(u+n-l)+(u-k)*(l-(u-k))+2*(u+n-l)*(u-k);
 return {Z(x),Z(x)*twice/2};
}
Jet det_rec(const Jet a[12][12],int m,int rows,int cols){
 if(!rows)return {1,0};
 int bi=-1,bn=100;for(int i=0;i<m;i++)if(rows>>i&1){int count=0;for(int j=0;j<m;j++)if((cols>>j&1)&&a[i][j].x!=0)count++;if(!count)return {};if(count<bn){bn=count;bi=i;if(count==1)break;}}
 Jet ans;int ip=__builtin_popcount(rows&((1<<bi)-1));
 for(int j=0;j<m;j++)if((cols>>j&1)&&a[bi][j].x!=0){int jp=__builtin_popcount(cols&((1<<j)-1));Jet v=mul(a[bi][j],det_rec(a,m,rows^(1<<bi),cols^(1<<j)));ans=add(ans,(ip+jp)&1?neg(v):v);}
 return ans;
}
Jet det(const Vec &U,const vector<Col>&cols,int n){int m=U.size();Jet a[12][12]{};for(int i=0;i<m;i++)for(int j=0;j<m;j++)a[i][j]=entry(U[i],cols[j].first,cols[j].second,n);return det_rec(a,m,(1<<m)-1,(1<<m)-1);}
struct A {Vec u,v;vector<Col> c;long long w;};
vector<A> assign(const Pat&P){
 vector<A> out;vector<Col> cols;
 function<void(int,int,int,long long)> r=[&](int i,int left,int minl,long long w){
  if(i==(int)P.k.size()){
   if(left)return;
   Vec u=P.u,v=P.v;vector<Col> c;long long w2=w;
   for(auto [k,l]:cols){if(l)c.push_back({k,l});else{auto a=find(u.begin(),u.end(),k),b=find(v.begin(),v.end(),k);if(a==u.end()||b==v.end())return;if(((a-u.begin())+(b-v.begin()))&1)w2=-w2;u.erase(a);v.erase(b);}}
   for(int j=0;j<(int)c.size();j++)if(c[j].first>u[j]||c[j].first>v[j])return;
   out.push_back({move(u),move(v),move(c),w2});return;
  }
  int k=P.k[i];for(int l=minl;l<=left;l++){
   if(l==0 && (!binary_search(P.u.begin(),P.u.end(),k)||!binary_search(P.v.begin(),P.v.end(),k)))continue;
   if(lower_bound(P.u.begin(),P.u.end(),k)==P.u.end()||*lower_bound(P.u.begin(),P.u.end(),k)>k+l)continue;
   if(lower_bound(P.v.begin(),P.v.end(),k)==P.v.end()||*lower_bound(P.v.begin(),P.v.end(),k)>k+l)continue;
   cols.push_back({k,l});r(i+1,left-l,i+1<(int)P.k.size()&&P.k[i+1]==k?l+1:0,w*fact[l]);cols.pop_back();
  }
 };r(0,H,0,1);return out;
}
void printvec(const Vec&v){cout<<"[";for(int i=0;i<(int)v.size();i++){if(i)cout<<",";cout<<v[i];}cout<<"]";}
int main(int argc,char**argv){H=argc>1?atoi(argv[1]):7;assert(H>=1&&H<=9);int chunk=argc>2?atoi(argv[2]):0,parts=argc>3?atoi(argv[3]):1;assert(chunk>=0&&chunk<parts);
 // Integer coefficient bound in companion; the first jet adds a factor <2^12.
 // All exact coefficients and signed determinants fit 256 bits for h<=9.
 for(int n=0;n<80;n++){binom[n][0]=binom[n][n]=1;for(int k=1;k<n&&k<=9;k++)binom[n][k]=binom[n-1][k-1]+binom[n-1][k];}fact[0]=1;for(int i=1;i<=9;i++)fact[i]=fact[i-1]*i;
 Vec u,v,k;rec(u,v,k,0,0,0,0,0);cerr<<"patterns "<<patterns.size()<<" chunk "<<chunk<<"/"<<parts<<"\n";
 for(size_t ip=chunk;ip<patterns.size();ip+=parts){auto &P=patterns[ip];np++;auto A=assign(P);vector<Jet> vals(2*H+2);
  for(int n=0;n<=2*H+1;n++)for(auto&a:A){Jet x=det(a.u,a.c,n);if(x.x==0&&x.y==0)continue;Jet y=det(a.v,a.c,n);if(y.x==0&&y.y==0)continue;long long four=0;for(auto [k,l]:a.c)four+=3*l*(l-1);Jet w{Z(a.w),Z(a.w)*four/4};assert(Z(a.w)*four%4==0);vals[n]=add(vals[n],mul(w,mul(x,y)));}
  for(int R=0;R<=1;R++){int D=2*H+R;vector<Z> v;for(auto x:vals)v.push_back(R?x.y:x.x);vector<Z>d;bool bad=false;for(int j=0;j<=D;j++){Z x=v[0];d.push_back(x);nt++;if(x!=0)nz++;if(x<0)bad=true;for(int i=0;i<2*H+1-j;i++)v[i]=v[i+1]-v[i];}if(R==0)assert(v[0]==0);if(bad){nb++;cout<<"[";printvec(P.u);cout<<",";printvec(P.v);cout<<",";printvec(P.k);cout<<","<<R<<",[";for(int j=0;j<=D;j++){if(j)cout<<",";cout<<d[j];}cout<<"]]\n";}}
 }
 cerr<<"h="<<H<<" R<=1 patterns="<<np<<" signs="<<nt<<" nonzero="<<nz<<" bad="<<nb<<"\n";
}
