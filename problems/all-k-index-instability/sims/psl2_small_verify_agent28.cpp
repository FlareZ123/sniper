// Independent certificate verifier for PSL(2,q) finite gap witnesses.
// Directly checks injectivity of A x B -> AB and inability to add ANY group element.
// The generator's difference sets and greedy cover logic are not used.
#include <array>
#include <cassert>
#include <iostream>
#include <vector>
#include <string>
#include <map>
#include <algorithm>
using namespace std;
using M=array<int,4>;
struct F{
 int q,p,f;vector<int> polynomial,minus;vector<vector<int>> plus,times;
 F(int Q):q(Q){p=2;while(q%p)++p;f=0;for(int u=q;u%p==0;u/=p)++f;
  if(q==8)polynomial={1,1,0};else if(q==16)polynomial={1,1,0,0};else if(q==25)polynomial={2,0};else if(q==27)polynomial={1,2,0};else assert(f==1);
  plus.assign(q,vector<int>(q));times=plus;minus.assign(q,-1);
  auto digits=[&](int a){vector<int> z(f);for(int &x:z){x=a%p;a/=p;}return z;};
  auto encode=[&](const vector<int>&z){int c=0;for(int i=f-1;i>=0;--i)c=p*c+z[i];return c;};
  for(int a=0;a<q;++a)for(int b=0;b<q;++b){if(f==1){plus[a][b]=(a+b)%p;times[a][b]=a*b%p;}else{
   auto u=digits(a),v=digits(b);vector<int> s(f),z(f);for(int i=0;i<f;++i)s[i]=(u[i]+v[i])%p;plus[a][b]=encode(s);
   // Horner multiply, reducing after each shift rather than long polynomial division.
   for(int j=f-1;j>=0;--j){int top=z.back();for(int i=f-1;i>0;--i)z[i]=(z[i-1]+p*p-top*polynomial[i])%p;z[0]=(p*p-top*polynomial[0])%p;for(int i=0;i<f;++i)z[i]=(z[i]+u[i]*v[j])%p;}
   times[a][b]=encode(z);
  }if(plus[a][b]==0)minus[a]=b;}
  for(int a=1;a<q;++a){auto v=times[a];sort(v.begin(),v.end());for(int i=0;i<q;++i)assert(v[i]==i);}
 }
 int dot(int a,int b,int c,int d)const{return plus[times[a][b]][times[c][d]];}
};
struct G{
 F f;int n;vector<M> g;vector<int> table;
 int code(const M&x)const{int v=0;for(int a:x)v=v*f.q+a;return v;}
 M norm(M x)const{M y;for(int i=0;i<4;++i)y[i]=f.minus[x[i]];return min(x,y);}
 G(int q):f(q){table.assign(q*q*q*q,-1); // enumerate literal determinant-one matrices in lexical order
  for(int a=0;a<q;++a)for(int b=0;b<q;++b)for(int c=0;c<q;++c)for(int d=0;d<q;++d){M x={a,b,c,d};if(x!=norm(x))continue;if(f.plus[f.times[a][d]][f.minus[f.times[b][c]]]!=1)continue;table[code(x)]=g.size();g.push_back(x);}
  n=g.size();assert(n==q*(q*q-1)/(f.p==2?1:2));
 }
 int product(int x,int y)const{const M&a=g[x],&b=g[y];M z;for(int i=0;i<2;++i)for(int j=0;j<2;++j)z[2*i+j]=f.dot(a[2*i],b[j],a[2*i+1],b[2+j]);int k=table[code(norm(z))];assert(k>=0);return k;}
 void check(const vector<int>&a,const vector<int>&b)const{
  vector<char> mark(n);for(int x:a){assert(0<=x&&x<n&&!mark[x]);mark[x]=1;}fill(mark.begin(),mark.end(),0);
  // Distinct products certify the packing, including distinct B elements.
  for(int y:b){assert(0<=y&&y<n);for(int x:a){int z=product(x,y);assert(!mark[z]);mark[z]=1;}}
  // Every additional translate A*y has a point in the packed union AB.
  for(int y=0;y<n;++y){bool meets=false;for(int x:a)if(mark[product(x,y)]){meets=true;break;}assert(meets);}
 }
};
vector<int> readvec(istream&in){int n;in>>n;assert(in&&n>0);vector<int>v(n);for(int &x:v)in>>x;assert(in);return v;}
int main(int argc,char**argv){assert(argc==2);int q=stoi(argv[1]);const map<int,int> end={{8,38},{11,46},{13,59},{16,98},{17,87},{19,88},{23,119},{25,134},{27,154},{29,171},{31,178},{37,238},{41,283},{47,343}};G group(q);
 for(int k=2;k<=end.at(q);++k){int Q,K,trial,d;cin>>Q>>K>>trial>>d;assert(cin&&Q==q&&K==k&&trial>=0&&trial<1000&&d>0&&d<=group.n);auto a=readvec(cin),b=readvec(cin),c=readvec(cin);assert(a.size()==size_t(k)&&b.size()!=c.size());group.check(a,b);group.check(a,c);}
 string excess;assert(!(cin>>excess));cerr<<"INDEPENDENT PASS q="<<q<<" through "<<end.at(q)<<'\n';
}
