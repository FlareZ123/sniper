// Independent exact modular certificates for A15's pair-ratio polynomials.
// First mode: evaluate R,S1 using degree-six polynomial division, then
// interpolate over a large prime. Second mode: compute resultant residues.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
#include <fstream>
#include <string>
using namespace std;
using I=int64_t; using Poly=vector<I>;
I p;
I add(I a,I b){a+=b;return a>=p?a-p:a;}
I sub(I a,I b){a-=b;return a<0?a+p:a;}
I mul(I a,I b){return a*b%p;}
I power(I a,I n){I r=1;while(n){if(n&1)r=mul(r,a);a=mul(a,a);n>>=1;}return r;}
I inv(I a){assert(a);return power(a,p-2);}
void trim(Poly&a){while(!a.empty()&&!a.back())a.pop_back();}
Poly rem(Poly a,const Poly& b){assert(!b.empty());I il=inv(b.back());while(a.size()>=b.size()){int d=a.size()-b.size();I c=mul(a.back(),il);for(int i=0;i<(int)b.size()-1;i++)a[d+i]=sub(a[d+i],mul(c,b[i]));a.pop_back();trim(a);}return a;}
I determinant(vector<Poly> a){I d=1;int n=a.size();for(int k=0;k<n;k++){int i=k;while(i<n&&!a[i][k])i++;if(i==n)return 0;if(i!=k){swap(a[i],a[k]);d=sub(0,d);}I q=a[k][k];d=mul(d,q);I iq=inv(q);for(i=k+1;i<n;i++)if(a[i][k]){I v=mul(a[i][k],iq);for(int j=k+1;j<n;j++)a[i][j]=sub(a[i][j],mul(v,a[k][j]));a[i][k]=0;}}return d;}
I direct(const Poly& f,const Poly& g,int k){int n=37-2*k;vector<Poly>a(n,Poly(n));for(int i=0;i<31-k;i++)for(int j=0;j<=6;j++)if(i+j>=k)a[i][i+j-k]=f[j];for(int i=0;i<6-k;i++)for(int j=0;j<=31;j++)if(i+j>=k)a[31-k+i][i+j-k]=g[j];return determinant(a);}
pair<I,I> evaluate(I r){Poly a(40);I t=1;for(int j=1;j<40;j++){a[j]=add(a[j-1],t);t=mul(t,r);}Poly f(a.begin()+33,a.begin()+40),g(a.begin()+1,a.begin()+33);if(!f.back())return {direct(f,g,0),direct(f,g,1)};Poly h=rem(g,f);h.resize(6);vector<Poly>m(6,Poly(6)),n(5,Poly(5));for(int i=0;i<6;i++){m[i]=h;if(i<5)for(int j=1;j<=5;j++)n[i][j-1]=h[j];if(i<5){I v=mul(h[5],inv(f[6]));for(int j=5;j>=1;j--)h[j]=sub(h[j-1],mul(v,f[j]));h[0]=sub(0,mul(v,f[0]));}}I R=mul(power(f[6],31),determinant(m)),S=mul(power(f[6],30),determinant(n));return {R,S};}
// Standard divided differences at distinct consecutive nodes 0,...,D.
Poly interpolate(Poly v){int D=(int)v.size()-1;Poly a(D+1),b{1};I fac=1;for(int k=0;k<=D;k++){I c=mul(v[0],fac);for(int j=0;j<(int)b.size();j++)a[j]=add(a[j],mul(c,b[j]));if(k==D)break;for(int i=0;i<D-k;i++)v[i]=sub(v[i+1],v[i]);b.push_back(0);for(int j=k+1;j>0;j--)b[j]=sub(b[j-1],mul(k,b[j]));b[0]=sub(0,mul(k,b[0]));fac=mul(fac,inv(k+1));}return a;}
void print(const Poly& a){for(I x:a)cout<<x<<' ';cout<<'\n';}
I result(Poly a,Poly b){I z=1;trim(a);trim(b);while(b.size()>1){int m=a.size()-1,n=b.size()-1;Poly c=rem(a,b);if(c.empty())return 0;if(m*n%2)z=sub(0,z);z=mul(z,power(b.back(),m-(int)c.size()+1));a=move(b);b=move(c);}return b.empty()?0:mul(z,power(b[0],(int)a.size()-1));}
// Read decimal coefficients once, reduce to each tested prime independently.
Poly readmod(const vector<string>& a){Poly b;for(auto &s:a){I x=0;for(char c:s)if(c!='-')x=add(mul(x,10),c-'0');if(s[0]=='-')x=sub(0,x);b.push_back(x);}return b;}
vector<string> readpoly(const char*path){ifstream f(path);int n;f>>n;vector<string>a(n);for(auto& x:a)f>>x;assert(f);return a;}
bool prime(I n){if(n<2||n%2==0)return n==2;for(I d=3;d*d<=n;d+=2)if(n%d==0)return false;return true;}
int main(int argc,char**argv){string mode=argv[1];if(mode=="interp"){p=stoll(argv[2]);assert(prime(p)&&p>1364&&p<2147483648LL);Poly R(1365),S(1365);for(int j=0;j<=1364;j++){auto [r,s]=evaluate(j);R[j]=r;S[j]=s;}for(int j:{0,1,2,7,23,1364}){auto [r,s]=evaluate(j);Poly f(7),g(32),a(40);I t=1;for(int k=1;k<40;k++){a[k]=add(a[k-1],t);t=mul(t,j);}for(int k=0;k<7;k++)f[k]=a[k+33];for(int k=0;k<32;k++)g[k]=a[k+1];assert(r==direct(f,g,0)&&s==direct(f,g,1));}print(interpolate(R));print(interpolate(S));}else if(mode=="resultants"){auto a=readpoly(argv[2]),b=readpoly(argv[3]);p=stoll(argv[4]);int n=stoi(argv[5]);for(int i=0;i<n;i++){do{p+=2;}while(!prime(p));assert(p<2147483648LL);cout<<p<<' '<<result(readmod(a),readmod(b))<<'\n';}}else assert(false);}
