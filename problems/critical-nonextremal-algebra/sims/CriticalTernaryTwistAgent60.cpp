// Exact finite cross-check of the scalar-fiber obstruction over F3.
// g++ -std=c++17 -O3 -Wall -Wextra CriticalTernaryTwistAgent60.cpp -o check
// ./check
// All 3^8 annihilator-line tables, both nonzero twist/scalar parameters.
// This is NOT a census of all 3D->4D HSP representations.
#include <array>
#include <vector>
#include <iostream>
#include <algorithm>
#include <cstdint>
using namespace std;
using V=vector<unsigned char>;
int md(int x){return ((x%3)+3)%3;}
struct Space{
 int n; vector<V> b; vector<int> p;
 Space(int n):n(n){}
 bool add(V v){for(int j=0;j<(int)b.size();j++){int a=v[p[j]]; if(a)for(int k=p[j];k<n;k++)v[k]=(v[k]+(3-a)*b[j][k])%3;}
 int i=0;while(i<n&&!v[i])i++;if(i==n)return false;
 if(v[i]==2)for(int k=i;k<n;k++)v[k]=(2*v[k])%3;
 // New row is zero at all earlier pivots. Eliminate in insertion order.
 b.push_back(move(v));p.push_back(i);return true;}
};
int pow3(int n){int x=1;while(n--)x*=3;return x;}
int dig(int x,int i){return x/pow3(i)%3;}
int addvec(int a,int b,int n){int x=0;for(int i=0;i<n;i++)x+=md(dig(a,i)+dig(b,i))*pow3(i);return x;}
int scvec(int a,int k,int n){int x=0;for(int i=0;i<n;i++)x+=md(dig(a,i)*k)*pow3(i);return x;}
struct Alg{
 int n; vector<vector<int>> prod; vector<vector<int>> tab;
 Alg(int n,vector<vector<int>> p):n(n),prod(p),tab(pow3(n),vector<int>(pow3(n))){
 for(int x=0;x<pow3(n);x++)for(int y=0;y<pow3(n);y++){
 int z=0;for(int i=0;i<n;i++)if(dig(x,i))for(int j=0;j<n;j++)if(dig(y,j)&&p[i][j])z=addvec(z,scvec(p[i][j],dig(x,i)*dig(y,j),n),n);
 tab[x][y]=z;
 }}
};
using Mask=__uint128_t;
Mask bit(int x){return Mask(1)<<x;}
Mask spanadd(Mask s,int v,int n){Mask t=s;for(int i=0;i<pow3(n);i++)if(s&bit(i)){t|=bit(addvec(i,v,n));t|=bit(addvec(i,scvec(v,2,n),n));}return t;}
vector<Mask> spaces(int n){vector<Mask> a={1};for(int i=0;i<(int)a.size();i++)for(int v=1;v<pow3(n);v++)if(!(a[i]&bit(v))){auto t=spanadd(a[i],v,n);if(find(a.begin(),a.end(),t)==a.end())a.push_back(t);}return a;}
bool si(const Alg&A,const vector<Mask>&ss){int z=pow3(A.n-1);for(auto s:ss)if(s!=1&&!(s&bit(z))){bool ideal=true;for(int x=1;x<pow3(A.n)&&ideal;x++)if(s&bit(x))for(int j=0;j<A.n;j++){int y=pow3(j);if(!(s&bit(A.tab[x][y]))||!(s&bit(A.tab[y][x]))){ideal=false;break;}}if(ideal)return false;}return true;}
Mask gen2(const Alg&A,int x,int y){Mask s=spanadd(spanadd(1,x,A.n),y,A.n);while(true){Mask t=s;for(int i=1;i<pow3(A.n);i++)if(s&bit(i))for(int j=1;j<pow3(A.n);j++)if(s&bit(j)){int k=A.tab[i][j];if(!(t&bit(k)))t=spanadd(t,k,A.n);}if(t==s)return s;s=t;}}
// D term functions, ignoring central input. Each product represented by u-output on 81 assignments, then z-output on 81.
// Multiplication involving variables or basis product terms; input e coordinates are zero for product terms.
struct Functions{
 int N=81; int a,b,c,d,f,g,h,i;
 array<V,2> E,U;
 Space S{162};
 Functions(array<int,8> p):a(p[0]),b(p[1]),c(p[2]),d(p[3]),f(p[4]),g(p[5]),h(p[6]),i(p[7]){
 for(int j=0;j<2;j++){E[j].resize(N);U[j].resize(N);}
 for(int k=0;k<N;k++){int x=k%9,y=k/9;E[0][k]=x%3;U[0][k]=x/3;E[1][k]=y%3;U[1][k]=y/3;}
 auto mult=[&](const V*ex,const V&ux,const V*ey,const V&uy){V v(162);for(int k=0;k<N;k++){int X=ex?(*ex)[k]:0,Y=ey?(*ey)[k]:0,P=ux[k],Q=uy[k];
 v[k]=(a*X*Y+c*X*Q+f*P*Y+h*P*Q)%3;
 v[N+k]=(b*X*Y+d*X*Q+g*P*Y+i*P*Q)%3;}return v;};
 for(int j=0;j<2;j++)for(int k=0;k<2;k++)S.add(mult(&E[j],U[j],&E[k],U[k]));
 for(int j=0;j<(int)S.b.size();j++){
 V x(S.b[j].begin(),S.b[j].begin()+N);
 for(int k=0;k<2;k++){S.add(mult(&E[k],U[k],nullptr,x));S.add(mult(nullptr,x,&E[k],U[k]));}
 for(int k=0;k<=j;k++){V y(S.b[k].begin(),S.b[k].begin()+N);S.add(mult(nullptr,x,nullptr,y));if(k!=j)S.add(mult(nullptr,y,nullptr,x));}
 }
 }
 vector<V> central(){vector<V> z;for(int j=0;j<(int)S.b.size();j++)if(S.p[j]>=N)z.emplace_back(S.b[j].begin()+N,S.b[j].end());return z;}
};
// Membership test: target generator evaluation e,u must belong to row space of constraints for central functions.
bool member(const vector<V>&z,const vector<array<int,2>>&pairs,int c){
 int m=z.size();if(!m)return true;Space rows(m);V goal(m);for(int j=0;j<m;j++)goal[j]=z[j][28]; // x=e=1, y=u=3, 1+9*3=28
 for(auto p:pairs){V row(m);for(int j=0;j<m;j++)row[j]=(z[j][p[0]]+c*z[j][p[1]])%3;rows.add(move(row));if((int)rows.b.size()==m)return true;}
 return !rows.add(goal);
}
int main(){
 auto s3=spaces(3),s4=spaces(4);cerr<<"spaces "<<s3.size()<<" "<<s4.size()<<"\n";
 vector<array<int,2>> allpairs[3];for(int t=1;t<=2;t++)for(int x=0;x<27;x++)for(int y=0;y<27;y++){
 int a=x%3,b=x/3%3,d=x/9,A=y%3,B=y/3%3,D=y/9;
 allpairs[t].push_back({a+3*b+9*(A+3*B),md(t*a)+3*d+9*(md(t*A)+3*D)});
 }
 long ds=0,as[3][3]={},eq[3][3]={},crit[3][3]={};for(int k=0;k<6561;k++){
 array<int,8> p;for(int j=0;j<8;j++)p[j]=dig(k,j);
 // D products in basis e,u,z
 vector<vector<int>> dp(3,vector<int>(3));
 dp[0][0]=3*p[0]+9*p[1];dp[0][1]=3*p[2]+9*p[3];dp[1][0]=3*p[4]+9*p[5];dp[1][1]=3*p[6]+9*p[7];
 Alg D(3,dp);if(!si(D,s3))continue;
 ds++;
 Functions F(p);auto z=F.central();
 for(int t=1;t<=2;t++)for(int c=1;c<=2;c++){
 vector<vector<int>> ap(4,vector<int>(4));
 ap[0][0]=3*p[0]+9*md(t*t*p[0])+27*md((1+c*t*t)*p[1]);
 ap[0][1]=3*p[2]+27*p[3];ap[1][0]=3*p[4]+27*p[5];
 ap[0][2]=9*md(t*p[2])+27*md(t*c*p[3]);ap[2][0]=9*md(t*p[4])+27*md(t*c*p[5]);
 ap[1][1]=3*p[6]+27*p[7];ap[2][2]=9*p[6]+27*md(c*p[7]);
 Alg A(4,ap);if(!si(A,s4))continue;
 as[t][c]++;
 if(!member(z,allpairs[t],c))continue;
 eq[t][c]++;
 vector<vector<int>> qp(3,vector<int>(3));for(int i=0;i<3;i++)for(int j=0;j<3;j++)qp[i][j]=ap[i][j]%27;
 Alg Q(3,qp);vector<array<int,2>> proper;
 for(int x=0;x<27;x++)for(int y=0;y<27;y++)if(gen2(Q,x,y)!=(bit(27)-1))proper.push_back(allpairs[t][x*27+y]);
 if(!member(z,proper,c)){crit[t][c]++;cout<<"SUCCESS "<<k<<" "<<t<<" "<<c<<" dimZ="<<z.size()<<"\n";cout.flush();}
 }
 if(k%500==0)cerr<<"progress "<<k<<" "<<ds<<"\n";
 }
 cout<<"D_SI "<<ds<<"\n";
 for(int t=1;t<=2;t++)for(int c=1;c<=2;c++)cout<<"t "<<t<<" c "<<c<<" A_SI "<<as[t][c]<<" equal "<<eq[t][c]<<" critical "<<crit[t][c]<<"\n";
}
