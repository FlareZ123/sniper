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
using namespace std;
constexpr int N=10; using Vec=array<int,N>; using Matrix=vector<Vec>;
int p,inv[512],S=1445;vector<int>C,CX,CE,psi;array<int,12>X,Y;vector<array<int,2>> good;vector<array<int,2>> mon;
int md(int x){x%=p;return x<0?x+p:x;}
int pivot(const Vec &v){for(int i=0;i<N;i++)if(v[i])return i;return N;}
int pw(int a,int n){int t=1;while(n--)t=md(t*a);return t;}
int dot(const Vec&a,const Vec&b){int t=0;for(int j=0;j<N;j++)t+=a[j]*b[j];return md(t);}
Vec eval(int s,int x,int y){Vec v;for(int j=0;j<N;j++){auto[a,b]=mon[j];v[j]=md(pw(s,a)*pw(y,b)*pw(x,3-a-b));}return v;}
Vec deriv(int s,int x,int y){Vec v;for(int j=0;j<N;j++){auto[a,b]=mon[j];v[j]=a?md(a*pw(s,a-1)*pw(y,b)*pw(x,3-a-b)):0;}return v;}
struct R{Vec v;bool target;int count;int idx;};
// Compute row coloops using relations in a fixed independent original-row basis.
vector<int> coloops(const vector<R>& M){array<Vec,N> echelon={},rep={};array<int,N> have={},nonessential={},orig={};int r=0;
 for(auto& row:M){Vec v=row.v,coef={};for(int j=0;j<N;j++)if(have[j]&&v[j]){int t=v[j];for(int k=j;k<N;k++)v[k]=md(v[k]-t*echelon[j][k]);for(int k=0;k<r;k++)coef[k]=md(coef[k]+t*rep[j][k]);}
  int j=pivot(v);if(j==N){for(int k=0;k<r;k++)if(coef[k])nonessential[k]=1;continue;}
  int z=inv[v[j]];for(int k=j;k<N;k++)v[k]=md(v[k]*z);Vec co={};for(int k=0;k<r;k++)co[k]=md(-z*coef[k]);co[r]=z;have[j]=1;echelon[j]=v;rep[j]=co;orig[r]=&row-M.data();r++;
 }
 vector<int> out;for(int i=0;i<r;i++){auto& row=M[orig[i]];if(!nonessential[i]&&row.target&&row.count==1)out.push_back(row.idx);}return out;
}
vector<int> test(const Vec&v){array<int,12> s={};for(int i=0;i<N;i++)s[i+2]=v[i];int st=0,yt=0;for(int i=0;i<12;i++){st+=s[i];yt+=Y[i];}st=md(st*inv[2]);yt=md(yt*inv[2]);array<int,4096> sh,yh;for(int m:C){int a=st,b=yt;for(int i=0;i<12;i++)if(m>>i&1){a-=s[i];b-=Y[i];}sh[m]=md(a);yh[m]=md(b);}
 map<pair<int,int>,pair<int,int>> points;for(int m:CX){auto &q=points[{sh[m],yh[m]}];q.first++;q.second=m;}
 vector<R>M;for(auto [q,z]:points)M.push_back({eval(q.first,1,q.second),true,z.first,z.second});
 Vec e={};for(int j=0;j<(int)CE.size();j++){auto w=eval(sh[CE[j]],3,yh[CE[j]]);for(int k=0;k<N;k++)e[k]=md(e[k]+psi[j]*w[k]);}M.push_back({e,true,1,-1});
 for(auto [i,j]:good){auto a=deriv(s[i]+s[j],X[i]+X[j],Y[i]+Y[j]),b=deriv(s[i],X[i],Y[i]),c=deriv(s[j],X[j],Y[j]);Vec w;for(int k=0;k<N;k++)w[k]=md(a[k]-b[k]-c[k]);M.push_back({w,false,1,-2});}
 return coloops(M);
}
string key(Vec v){string s;for(int a:v){s+=char(a&255);s+=char(a>>8);}return s;}
void norm(Vec&v){int j=pivot(v);assert(j<N);int t=inv[v[j]];for(int i=j;i<N;i++)v[i]=md(v[i]*t);}
int main(int argc,char**argv){p=argc>1?atoi(argv[1]):7;int lo=argc>2?atoi(argv[2]):0,hi=argc>3?atoi(argv[3]):22;assert(p<512);for(int i=1;i<p;i++)for(int j=1;j<p;j++)if(md(i*j)==1){inv[i]=j;break;}for(int i=0;i<12;i++)X[i]=(S>>i)&1;
 for(int m=0;m<4096;m++){int a=0;for(int i=0;i<12;i++)if(m>>i&1)a^=i+4;if(a==0){C.push_back(m);if(__builtin_popcount(m&S)==2)CX.push_back(m);if((m&S)==0)CE.push_back(m);}}assert(CX.size()==120&&CE.size()==8);
 set<int> chars={0};for(int i=0;i<12;i++){int c=0;for(int j=0;j<8;j++)if(CE[j]>>i&1)c|=1<<j;chars.insert(c);}assert(chars.size()==7);int missing=-1;for(int m=0;m<4096;m++){int c=0;for(int j=0;j<8;j++)if(__builtin_popcount(m&CE[j])&1)c|=1<<j;if(!chars.count(c)){missing=c;break;}}assert(missing>=0);for(int j=0;j<8;j++)psi.push_back((missing>>j&1)?-1:1);
 for(int a=0;a<=3;a++)for(int b=0;b<=3-a;b++)mon.push_back({a,b});assert(mon.size()==N);
 for(int i=1;i<12;i++)for(int j=i+1;j<12;j++)if((i/4==0&&j/4==0)||((4^(i+4)^(j+4))==0))good.push_back({i,j});assert(good.size()==7);for(auto [i,j]:good)assert(X[i]*X[j]==0);
 ifstream in("proj_patterns.txt");int n=0;long long all=0,allsurv=0;while(in>>Y[0]){for(int i=1;i<12;i++)in>>Y[i];if(n<lo||n>=hi){n++;continue;}
 ifstream ff("arr_"+to_string(p)+"_"+to_string(n)+".txt");int r;unordered_set<string> tested;long long surv=0;auto st=chrono::steady_clock::now();ofstream out("surv_"+to_string(p)+"_"+to_string(n)+".txt");while(ff>>r){Matrix A(r);for(auto&v:A)for(int&i:v)ff>>i;vector<int> piv,free;for(auto&v:A)piv.push_back(pivot(v));for(int i=0;i<N;i++)if(find(piv.begin(),piv.end(),i)==piv.end())free.push_back(i);assert(free.size()<=2&&free.size()>=1);vector<Vec> basis;for(int i:free){Vec v={};v[i]=1;for(int k=0;k<r;k++)v[piv[k]]=md(-A[k][i]);basis.push_back(v);}vector<Vec> vs=basis;if(basis.size()==2)for(int t=1;t<p;t++){Vec v;for(int j=0;j<N;j++)v[j]=md(basis[0][j]+t*basis[1][j]);vs.push_back(v);}for(auto v:vs){norm(v);if(!tested.insert(key(v)).second)continue;auto c=test(v);if(!c.empty()){surv++;for(int a:v)out<<a<<" ";out<<": ";for(int a:c)out<<a<<",";out<<"\n";}}}
 cout<<"p="<<p<<" pattern="<<n<<" tested="<<tested.size()<<" compatible="<<surv<<" sec="<<chrono::duration<double>(chrono::steady_clock::now()-st).count()<<endl;all+=tested.size();allsurv+=surv;n++;}
 cout<<"total "<<all<<" compatible "<<allsurv<<" missing="<<missing<<endl;
}
