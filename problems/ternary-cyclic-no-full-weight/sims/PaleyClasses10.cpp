// Exact finite certificates for ternary cyclic codes, Agent 10, 2026-12-07.
// C++17, no external libraries. Assertions must be enabled.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <set>
#include <vector>
using namespace std;
using U=uint64_t;
using V=vector<int>;
int m3(int x){x%=3;return x<0?x+3:x;}
int ep(int j){return j&1?-1:1;}
U enc(const V&t){U u=0;for(auto i=t.rbegin();i!=t.rend();i++)u=u*3+*i;return u;}
V dec(U u,int q){V t(q);for(int&x:t){x=u%3;u/=3;}return t;}
V conv(const V&a,const V&b){int q=a.size();V c(q);for(int i=0;i<q;i++)for(int j=0;j<q;j++)c[(i+j)%q]=m3(c[(i+j)%q]+a[i]*b[j]);return c;}
V binary(U b,int q){V a(q);for(int j=0;j<q;j++)a[j]=(b>>j)&1;return a;}
int aug(const V&a){return accumulate(a.begin(),a.end(),0)%3;}
// All kernels of augmentation 1, modulo independent cyclic shifts.
void threeCubes(int q){
 U p=1,all=(U(1)<<q)-1;for(int j=0;j<q;j++)p*=3;
 vector<V>L;for(U i=0;i<p;i++){V t=dec(i,q);if(aug(t)!=1)continue;V s=t;bool minimal=true;for(int j=1;j<q;j++){rotate(s.begin(),s.begin()+1,s.end());if(enc(s)<i)minimal=false;}if(minimal)L.push_back(t);}
 assert(L.size()==size_t(q==3?3:729));
 struct Img{U one,two,b;int s;};vector<vector<Img>> images;vector<U> bs;
 for(U b=0;b<=all;b++)bs.push_back(b);
 sort(bs.begin(),bs.end(),[](U a,U b){int x=__builtin_popcountll(a),y=__builtin_popcountll(b);return x==y?a<b:x<y;});
 for(auto&t:L){vector<Img> v;for(U b:bs){V z=conv(t,binary(b,q));U a=0,c=0;for(int i=0;i<q;i++){if(z[i]==1)a|=U(1)<<i;if(z[i]==2)c|=U(1)<<i;}v.push_back({a,c,b,__builtin_popcountll(b)%3});}images.push_back(move(v));}
 U good=0;for(size_t i=0;i<L.size();i++)for(size_t j=i;j<L.size();j++){
  int ok=0;for(auto a:images[i]){for(auto b:images[j]){int k=(a.s+b.s)%3;if(!k||(ok&(1<<k)))continue;U a0=all^(a.one|a.two),b0=all^(b.one|b.two);if(((a0&b.two)|(a.one&b.one)|(a.two&b0))==0){
   // Recompute the found certificate by direct coefficient convolution.
   V y=binary(a.b,q),z=binary(b.b,q),x=conv(L[i],y),w=conv(L[j],z);for(int c=0;c<q;c++){x[c]=m3(x[c]+w[c]);assert(x[c]<2);}assert(aug(x)==k&&(aug(y)+aug(z))%3==k);ok|=1<<k;if(ok==6)break;}}
   if(ok==6)break;}
  assert(ok==6);good++;
 }
 assert(good==U(q==3?6:266085));cout<<"three cubes q="<<q<<" kernels="<<L.size()<<" pairs="<<good<<" both residues PASS\n";
}
// F9 = F3[i], i^2=-1, encode a+3b for a+b*i.
int a9(int a,int b){return (a%3+b%3)%3+3*((a/3+b/3)%3);}
int m9(int a,int b){return m3(a%3*(b%3)-a/3*(b/3))+3*m3(a%3*(b/3)+a/3*(b%3));}
int c9(int a){return a%3+3*m3(-(a/3));}
int p9(int a,int e){int r=1;while(e){if(e&1)r=m9(r,a);a=m9(a,a);e>>=1;}return r;}
void checkT(const V&t,int d){int h=t.size();assert(aug(t)==2);for(int k=0;k<h;k++){assert(t[(h-k)%h]==m3(ep(k)*t[k]));int a=0;for(int i=0;i<h;i++)a+=t[i]*t[(i+k)%h];assert(m3(a)==m3((k==0)-d*(1+ep(k))));}int z=0;for(int j=0;j<h;j++)z=a9(z,m9(t[j],p9(3,j%4)));assert(z==3||z==6);}
// Exhaustive binary solving of T x=x, with x_0=1 and x_i=1+b_i.
V witness(const V&t,int d){int h=t.size();assert(h<63);vector<V>A(h+2,V(h+1));
 for(int j=0;j<h;j++){A[0][j]=m3(d*ep(j));A[1][j]=d;}A[0][h]=1;A[1][h]=2;
 for(int i=0;i<h;i++){for(int j=0;j<h;j++)A[i+2][j]=m3(ep(i)*t[(j-i+h)%h]-(i==j));A[i+2][h]=1;}
 int rank=0;V pivot,free;
 for(int j=0;j<h;j++){int k=rank;while(k<h+2&&!A[k][j])k++;if(k==h+2){free.push_back(j);continue;}swap(A[k],A[rank]);if(A[rank][j]==2)for(int&x:A[rank])x=m3(2*x);for(int i=0;i<h+2;i++)if(i!=rank&&A[i][j]){int c=A[i][j];for(int l=0;l<=h;l++)A[i][l]=m3(A[i][l]-c*A[rank][l]);}pivot.push_back(j);rank++;}
 for(int i=rank;i<h+2;i++){for(int j=0;j<h;j++)assert(!A[i][j]);if(A[i][h])return {};}
 for(int i=0;i<rank;i++)for(int j=0;j<rank;j++)assert(A[i][pivot[j]]==(i==j));
 U one=0,two=0,all=(U(1)<<rank)-1;for(int i=0;i<rank;i++){if(A[i][h]==1)one|=U(1)<<i;if(A[i][h]==2)two|=U(1)<<i;}
 vector<U>o(free.size()),p(free.size());for(size_t k=0;k<free.size();k++)for(int i=0;i<rank;i++){int v=m3(-A[i][free[k]]);if(v==1)o[k]|=U(1)<<i;if(v==2)p[k]|=U(1)<<i;}
 U prev=0;for(U z=0;z<(U(1)<<free.size());z++){
  U g=z^(z>>1);if(z){int k=__builtin_ctzll(g^prev);U a=o[k],b=p[k];if(!(g&(U(1)<<k)))swap(a,b);U zero=all^(one|two),c=all^(a|b);U n1=(zero&a)|(one&c)|(two&b),n2=(zero&b)|(one&a)|(two&c);one=n1;two=n2;}prev=g;
  if(!two){V out(h);for(int i=0;i<rank;i++)out[pivot[i]]=(one>>i)&1;for(size_t i=0;i<free.size();i++)out[free[i]]=(g>>i)&1;
   int a=0,b=1;for(int j=0;j<h;j++){a+=d*ep(j)*(1+out[j]);b+=d*(1+out[j]);}assert(m3(a)==1&&m3(b)==0);for(int i=0;i<h;i++){a=1;for(int j=0;j<h;j++)a+=t[(j-i+h)%h]*(1+out[j]);assert(m3(ep(i)*a)==1+out[i]);}return out;}
 }
 return {};
}
// CRT enumeration of all necessary Paley kernels for h=4q, q=3 or 9.
vector<V> formal(int q,int d){int h=4*q,eu=q;while(eu%4!=1)eu+=q;int ev=(1-eu+h)%h;
 vector<V>wp(q,V(q));wp[0][0]=1;for(int k=1;k<q;k++)for(int j=0;j<q;j++)wp[k][j]=m3(wp[k-1][(j+q-1)%q]-wp[k-1][(j+1)%q]);
 vector<V>As,Bs;int half=(q-1)/2,m=1;for(int j=0;j<half;j++)m*=3;
 for(int z=0;z<m;z++){V A(q);A[0]=2;int a=z;for(int k=1;k<q;k++){if(k%2){A[k]=a%3;a/=3;}else{int s=0;for(int j=1;j<k;j++)s+=ep(j)*A[j]*A[k-j];A[k]=m3((k==q-1?-d:0)-s);}}As.push_back(A);}
 for(int b0:{3,6}){vector<V>B{V{b0}};for(int k=1;k<=half;k++){vector<V>next;for(const auto&a:B){int s=0;for(int j=1;j<k;j++)s=a9(s,m9(a[j],c9(a[k-j])));for(int b=0;b<9;b++){int v=a9(m9(b,c9(b0)),m9(c9(b),b0));if(a9(s,v)==0){auto c=a;c.push_back(b);next.push_back(c);}}}assert(next.size()==3*B.size());B=move(next);}for(auto&b:B)Bs.push_back(move(b));}
 assert(As.size()==size_t(m)&&Bs.size()==size_t(2*m));vector<V>out;
 for(const auto&A:As)for(const auto&B:Bs){V t(h);for(int k=0;k<q;k++){int b=k%2?0:B[k/2];for(int l=0;l<4;l++){int c=a9(A[k],m3(ep(k+l)*A[k]));c=a9(c,m9(p9(3,(4-l)%4),b));c=a9(c,m9(p9(6,(4-l)%4),c9(b)));assert(c<3);for(int j=0;j<q;j++){int p=(eu*l+ev*j)%h;t[p]=m3(t[p]+c*wp[k][j]);}}}checkT(t,d);out.push_back(move(t));}
 set<U>check;for(auto&t:out)assert(check.insert(enc(t)).second);return out;
}
void paleyClasses(int q){int h=4*q;for(int d:{1,2}){auto vs=formal(q,d);set<U>all,seen;for(auto&t:vs)all.insert(enc(t));int good=0,bad=0,goodv=0,badv=0;
 for(auto&t:vs){if(seen.count(enc(t)))continue;set<U>orbit;for(int a=1;a<h;a++)if(gcd(a,h)==1){V s(h);for(int j=0;j<h;j++)s[j]=t[(a*j)%h];orbit.insert(enc(s));}for(U k:orbit){assert(all.count(k));assert(seen.insert(k).second);}auto w=witness(t,d);if(w.empty()){bad++;badv+=orbit.size();}else{good++;goodv+=orbit.size();}}
 assert(seen==all);if(q==3){assert(vs.size()==18&&good==3&&bad==3&&goodv==6&&badv==12);}else{assert(vs.size()==13122&&good==1025&&bad==112&&goodv==11994&&badv==1128);}
 cout<<"Paley h="<<h<<" d="<<d<<" vectors="<<vs.size()<<" good="<<goodv<<" bad="<<badv<<" good classes="<<good<<" bad classes="<<bad<<" PASS\n";
 }}
// Direct full-length verification of four new exact opposite-pair witnesses.
void primeCase(int n,int f,int h,int g,const char*bits){assert(n==4*f+1&&f%2==1&&n%12==1&&(n-1)%h==0&&h%2==0);for(int a=2;a*a<=n;a++)assert(n%a);int a=1;for(int i=1;i<=f;i++){a=a*3%n;assert((a==1)==(i==f));}
 int d=(n-1)/h;V x(n),phi(n);x[0]=1;for(int j=1;j<n;j++)phi[j]=-1;for(int j=1;j<n;j++)phi[j*j%n]=1;
 a=1;for(int j=0;j<n-1;j++){assert(!x[a]&&(bits[j%h]=='0'||bits[j%h]=='1'));x[a]=1+bits[j%h]-'0';a=a*g%n;}assert(a==1&&bits[h]=='\0'&&aug(x)==0);for(int k=0;k<n;k++){assert(x[k]==1||x[k]==2);int s=0;for(int j=0;j<n;j++)s+=phi[(k-j+n)%n]*x[j];assert(m3(s)==x[k]);}cout<<"prime "<<n<<" all "<<n<<" Paley rows PASS; exact N=9\n";
}
int main(){threeCubes(3);threeCubes(9);paleyClasses(3);paleyClasses(9);
 primeCase(3229,807,6,6,"111011");primeCase(3637,909,36,2,"110000110101111001000001000010010111");primeCase(4021,1005,30,2,"010010011111001000100100010110");primeCase(4909,1227,6,6,"111010");}
