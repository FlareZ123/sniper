#include <array>
#include <vector>
#include <map>
#include <set>
#include <unordered_set>
#include <iostream>
#include <fstream>
#include <string>
#include <algorithm>
#include <chrono>
#include <cassert>
#include <numeric>
#include <boost/multiprecision/cpp_int.hpp>
using namespace std; using boost::multiprecision::cpp_int;
using I=long long; using Z=cpp_int; using Vec=array<I,10>; using Matrix=vector<Vec>;
const int N=10,S=1445;vector<int>C,CX,CE,psi;array<I,12>X,Y;vector<array<int,2>> good,mon;
int pivot(const Vec &v){for(int i=0;i<N;i++)if(v[i])return i;return N;}
I pw(I a,int n){I t=1;while(n--)t*=a;return t;}
Z gc(Z a,Z b){if(a<0)a=-a;if(b<0)b=-b;while(b!=0){Z c=a%b;a=b;b=c;}return a;}
void primitive(vector<Z>&a){Z d=0;for(auto&v:a){d=gc(d,v);if(d==1)break;}if(d>1)for(auto&v:a)v/=d;}
I binom(int a,int b){if(b<0||b>a)return 0;I r=1;for(int i=1;i<=b;i++)r=r*(a-i+1)/i;return r;}
using Row=vector<Z>;
Row calc(I s,I t,I x,I y,int deriv,int shift,int dim){Row v;for(auto [a,b]:mon){int e=a-deriv;for(int j=0;j<(dim==1?1:a+1);j++){
 if(e<0||j-shift<0||j-shift>e)v.push_back(0);else v.push_back(Z(deriv?a:1)*binom(e,j-shift)*pw(s,e-j+shift)*pw(t,j-shift)*pw(y,b)*pw(x,3-a-b));
 }}return v;}
struct R{Row v;bool target;int idx;};
// Integer relations: for every target coordinate take gcd of its coefficients in the relations found.
vector<Z> relation_gcd(const vector<R>& M){int n=M[0].v.size(),r=0;vector<Row> echelon(n);vector<int> orig;vector<Z> g(M.size());
 for(int i=0;i<(int)M.size();i++){Row v=M[i].v;v.resize(2*n+1);v[n+r]=1;for(int j=0;j<n;j++)if(v[j]!=0&&!echelon[j].empty()){Z a=echelon[j][j],b=v[j];for(int k=0;k<=2*n;k++)v[k]=a*v[k]-b*echelon[j][k];primitive(v);}
  int j=0;while(j<n&&v[j]==0)j++;if(j==n){
   // Direct check of every emitted integral relation, independent of elimination.
   assert(v[n+r]!=0);
   for(int c=0;c<n;c++){Z sum=v[n+r]*M[i].v[c];for(int k=0;k<r;k++)sum+=v[n+k]*M[orig[k]].v[c];assert(sum==0);}
   for(int k=0;k<r;k++)g[orig[k]]=gc(g[orig[k]],v[n+k]);g[i]=gc(g[i],v[n+r]);}else{assert(r<n);echelon[j]=move(v);orig.push_back(i);r++;}}
 return g;
}
vector<R> rows(const vector<Vec>&basis){int dim=basis.size();array<I,12>s={},t={};for(int i=0;i<N;i++){s[i+2]=basis[0][i];if(dim==2)t[i+2]=basis[1][i];}array<I,4096> sh,th,yh;for(int m:C){I a=0,b=0,c=0;for(int i=0;i<12;i++){int sign=m>>i&1?-1:1;a+=sign*s[i];b+=sign*t[i];c+=sign*Y[i];}sh[m]=a;th[m]=b;yh[m]=c;}
 vector<R>M;for(int m:CX)M.push_back({calc(sh[m],th[m],2,yh[m],0,0,dim),true,m});
 Row e=calc(0,0,0,0,0,0,dim);for(int j=0;j<(int)CE.size();j++){auto w=calc(sh[CE[j]],th[CE[j]],6,yh[CE[j]],0,0,dim);for(size_t k=0;k<e.size();k++)e[k]+=psi[j]*w[k];}M.push_back({e,true,-1});
 for(auto [i,j]:good)for(int shift=0;shift<dim;shift++){auto a=calc(s[i]+s[j],t[i]+t[j],X[i]+X[j],Y[i]+Y[j],1,shift,dim),b=calc(s[i],t[i],X[i],Y[i],1,shift,dim),c=calc(s[j],t[j],X[j],Y[j],1,shift,dim);for(size_t k=0;k<a.size();k++)a[k]-=b[k]+c[k];M.push_back({a,false,-2});}
 return M;}
int main(int argc,char**argv){int lo=argc>1?atoi(argv[1]):0,hi=argc>2?atoi(argv[2]):22;for(int i=0;i<12;i++)X[i]=(S>>i)&1;
 for(int m=0;m<4096;m++){int a=0;for(int i=0;i<12;i++)if(m>>i&1)a^=i+4;if(a==0){C.push_back(m);if(__builtin_popcount(m&S)==2)CX.push_back(m);if((m&S)==0)CE.push_back(m);}}assert(CX.size()==120&&CE.size()==8);
 set<int> chars={0};for(int i=0;i<12;i++){int c=0;for(int j=0;j<8;j++)if(CE[j]>>i&1)c|=1<<j;chars.insert(c);}assert(chars.size()==7);int missing=-1;for(int m=0;m<4096;m++){int c=0;for(int j=0;j<8;j++)if(__builtin_popcount(m&CE[j])&1)c|=1<<j;if(!chars.count(c)){missing=c;break;}}assert(missing>=0);for(int j=0;j<8;j++)psi.push_back((missing>>j&1)?-1:1);
 for(int a=0;a<=3;a++)for(int b=0;b<=3-a;b++)mon.push_back({a,b});assert(mon.size()==N);
 for(int i=1;i<12;i++)for(int j=i+1;j<12;j++)if((i/4==0&&j/4==0)||((4^(i+4)^(j+4))==0))good.push_back({i,j});assert(good.size()==7);for(auto [i,j]:good)assert(X[i]*X[j]==0);
 ifstream in("proj_patterns.txt");int n=0;set<Z> exceptional;long long all=0,allbad=0;while(in>>Y[0]){for(int i=1;i<12;i++)in>>Y[i];if(n<lo||n>=hi){n++;continue;}
 ifstream ff("arr_Q_"+to_string(n)+".txt");int r;long long count=0,bad=0;auto st=chrono::steady_clock::now();ofstream out("surv_Q_"+to_string(n)+".txt");while(ff>>r){Matrix A(r);for(auto&v:A)for(I&i:v)ff>>i;vector<int> piv,free;for(auto&v:A)piv.push_back(pivot(v));for(int i=0;i<N;i++)if(find(piv.begin(),piv.end(),i)==piv.end())free.push_back(i);assert(free.size()<=2&&free.size()>=1);I d=1;for(int k=0;k<r;k++)d=lcm(d,A[k][piv[k]]);vector<Vec> basis;for(int i:free){Vec v={};v[i]=d;for(int k=0;k<r;k++)v[piv[k]]=-(d/A[k][piv[k]])*A[k][i];I g=0;for(I a:v)g=gcd(g,a);for(I&a:v)a/=g;basis.push_back(v);}auto M=rows(basis);auto gcds=relation_gcd(M);bool fail=false;for(size_t i=0;i<M.size();i++)if(M[i].target){if(gcds[i]==0)fail=true;else{Z v=gcds[i];while(v%2==0)v/=2;while(v%3==0)v/=3;while(v%5==0)v/=5;if(v>1)exceptional.insert(v);}}
 count++;if(fail){bad++;out<<basis.size();for(auto&v:basis)for(auto a:v)out<<" "<<a;out<<" : ";for(size_t i=0;i<M.size();i++)if(M[i].target&&gcds[i]==0)out<<M[i].idx<<",";out<<"\n";}}
 cout<<"Q pattern="<<n<<" spaces="<<count<<" failed="<<bad<<" exc="<<exceptional.size()<<" sec="<<chrono::duration<double>(chrono::steady_clock::now()-st).count()<<endl;all+=count;allbad+=bad;n++;}
 cout<<"total "<<all<<" failed "<<allbad<<" missing="<<missing<<" exceptional:";for(auto&a:exceptional)cout<<" "<<a;cout<<endl;
}
