// Exact diagnostic for the M-represented six-weight direct-match theorem.
// g++ -O3 -std=c++17 represented_m_direct_agent9.cpp -o check; ./check 350
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdlib>
#include <iostream>
#include <map>
#include <numeric>
#include <set>
#include <string>
#include <vector>
using namespace std;
using V=vector<int>;using LL=long long;using I=__int128_t;
bool rep2(int a,int b,int n){if(n<0)return false;int g=gcd(a,b);if(n%g)return false;a/=g;b/=g;n/=g;for(int i=0;i<a&&i*b<=n;++i)if((n-i*b)%a==0)return true;return false;}
bool rep3(int a,int b,int c,int n){for(int i=0;i*c<=n;++i)if(rep2(a,b,n-i*c))return true;return false;}
bool regular(int C,const V&w,const vector<V>&ds){for(int x:w)for(int e:ds[x]){int l=0,r=0;for(int z:w){l+=z%e==0;r+=(C-z)%e==0;}if(l>r)return false;}return true;}
bool no_pair(int C,const V&w){for(int i=0;i<int(w.size());++i)for(int j=i+1;j<int(w.size());++j){int k=0;for(int z:w)k+=rep2(w[i],w[j],C-z);if(k<2)return false;}return true;}
LL coeffs(int C,const V&w){int T=(int(w.size())*C-2*accumulate(w.begin(),w.end(),0))/2;assert(T>=0);vector<I>f(T+1);f[0]=1;for(int z:w)for(int i=z;i<=T;++i)f[i]+=f[i-z];for(int z:w)for(int i=T;i>=C-z;--i)f[i]-=f[i-(C-z)];for(I x:f)assert(x>=0);return T+1;}
// Signed difference in <a,b>: choose smaller negative part of the two
// canonical opposite-sign representatives when a positive value is a gap.
int diff2(int a,int b,int r){if(r<0)return -r+diff2(a,b,-r);int g=gcd(a,b);assert(r%g==0);if(rep2(a,b,r))return 0;int i=0;while((r-i*a)%b)++i;assert(i<b/g);int j=(i*a-r)/b;assert(j>0&&j<a/g);return min(j*b,(b/g-i)*a);}
int diff3(int a,int b,int c,int q){int e=gcd(gcd(a,b),c),g=gcd(a,b),L=lcm(a,b),J=g/e*c;assert(q>0&&q%e==0);int z=0;while((q-z*c)%g)++z;assert(z<g/e);if(2*z>g/e)z-=g/e;int s=diff2(a,b,q-z*c)+max(0,-z*c);assert(rep3(a,b,c,s)&&rep3(a,b,c,s+q));assert(4*s<=max(2*J,2*(L-q)+J));return s;}
struct Stats{LL orientation=0,cases=0,primitive=0,direct_cases=0,all_matches=0,coeff=0,translations=0,permutation_labels=0;map<string,LL> branch;};
void verify(int C,int T,int U,int a,int b,int c,int u,int v,Stats&out){
 int M=C-1,X=C-u,Y=C-v,e=gcd(gcd(a,b),c),F=lcm(a,b)+U-a-b-c,d=min({a,b,c});assert(T%a==0&&T%b==0&&U%c==0&&rep2(a,b,U));assert(Y%e==0&&M%e==0&&X%e==0&&u%e==1%e&&v%e==1%e);
 int z[4]={Y,C-a,C-b,C-c};bool found=false;auto inS=[&](int n){return rep3(a,b,c,n);};
 for(int i=0;i<4;++i)for(int j=0;j<4;++j)if(i!=j&&z[i]%u==0&&z[j]%v==0){
  found=true;++out.all_matches;V rem;for(int t=0;t<4;++t)if(t!=i&&t!=j)rem.push_back(z[t]);int W=rem[0],Z=rem[1],w=0,kbox=1,r=0,s=0;
  if(e==1||i!=0&&j!=0){if(e>1){assert(W==Y);swap(W,Z);}s=diff3(a,b,c,Z);assert(2*s<C&&s<W);s+=((W-s)/d)*d;r=W-s;assert(0<r&&r<Z);assert(inS(s)&&inS(s+Z));out.translations+=2;++out.branch[e==1?"primitive ordinary interval":"nonprimitive Y unused"];}
  else{w=i==0?u:v;kbox=Y/w;assert(kbox%e==0&&w%e==1%e&&W%e==1%e&&Z%e==1%e);
   if(w==u){if(!inS(W-1))swap(W,Z);s=W-1;r=1;assert(inS(s)&&s+Z-w>F);++out.branch["nonprimitive u matches Y"];}
   else{assert(w==v&&C%v==0&&3*v<=C);if(W<Z)swap(W,Z);int p=C-W,q=C-Z,k=a+b+c-p-q,Q=Z-v;assert(p<=q&&Q>0&&Q%e==0);
    if(3*p<=C){s=diff3(a,b,c,Q);assert(s<W);++out.branch["nonprimitive v matches Y, one small remaining insider"];}
    else{assert(p*2==X&&q*2==M&&k==4*e);int p0=p/e,q0=q/e,Q0=Q/e,E=p0%2==0?p0:q0,O=p0%2==1?p0:q0;assert(E%4==2&&O%2==1);int h=0;if(Q0%4==0)h=0;else if(Q0%4==2)h=max(0,E-Q0);else if(Q0%4==O%4)h=max(0,O-Q0);else{h=E;assert(E+Q0>=O);}s=e*h;assert(s<W&&inS(s)&&inS(s+Q));++out.branch["nonprimitive v matches Y, two large remaining insiders"];}
    s+=((W-s)/d)*d;r=W-s;assert(0<r&&r<Z);assert(s+Q+Y>F);
   }
   assert(inS(s)&&inS(s+Z-w)&&inS(s+Z-w+Y));out.translations+=3;
  }
  // Check permutation on all labeled interval/box pairs, including wrap.
  vector<bool>seen(Z*kbox);for(int h=0;h<Z;++h)for(int t=0;t<kbox;++t){int h1=(h+r)%Z,t1=(t+(h+r>=Z&&w>0))%kbox;int idx=h1*kbox+t1;assert(!seen[idx]);seen[idx]=1;int delta=h1-h+(t1-t)*w;assert(inS(W-delta));++out.permutation_labels;}
 }
 if(found){++out.direct_cases;out.coeff+=coeffs(C,{1,a,b,c,u,v});}
}
int main(int argc,char**argv){int N=argc>1?atoi(argv[1]):350;assert(5<=N&&N<=1000);vector<V>ds(N+1);for(int i=1;i<=N;++i)for(int j=i;j<=N;j+=i)ds[j].push_back(i);set<array<int,6>>cases;Stats out;
 for(int C=5;C<=N;++C){int M=C-1;for(int X=C/2+1;X<=C-2;++X){int u=C-X;for(int typ=0;typ<2;++typ){int T=typ?M:X,U=typ?X:M;for(int a:ds[T])if(a>1&&2*a<C)for(int b:ds[T])if(b>=a&&2*b<C&&rep2(a,b,U))for(int c:ds[U])if(c>1&&2*c<C&&rep2(a,c,T)&&rep2(b,c,T)&&rep2(a,c,U)&&rep2(b,c,U)&&!rep3(a,b,c,C)&&!rep3(a,b,c,C-a)&&!rep3(a,b,c,C-b)&&!rep3(a,b,c,C-c))for(int v=2;2*v<C;++v){int Y=C-v;if(rep3(a,b,c,Y))continue;V w={1,a,b,c,u,v};if(!regular(C,w,ds)||!no_pair(C,w))continue;++out.orientation;array<int,3>t={a,b,c};sort(t.begin(),t.end());if(!cases.insert({C,t[0],t[1],t[2],u,v}).second)continue;++out.cases;out.primitive+=gcd(gcd(a,b),c)==1;verify(C,T,U,a,b,c,u,v,out);}}}}
 cout<<"C <= "<<N<<"; split orientations "<<out.orientation<<"; canonical distinguished triples "<<out.cases<<"; gcd1 "<<out.primitive<<"; gcd>1 "<<out.cases-out.primitive<<"\n";
 cout<<"direct-match cases "<<out.direct_cases<<"; no direct match "<<out.cases-out.direct_cases<<"; ordered direct-match choices "<<out.all_matches<<"\n";for(auto[s,n]:out.branch)cout<<s<<": "<<n<<"\n";cout<<"direct coefficient checks "<<out.coeff<<"; algebraic translations "<<out.translations<<"; permutation-label checks "<<out.permutation_labels<<" PASS\n";
}
