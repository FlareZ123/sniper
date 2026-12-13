// Exact signed exclusive graph screen, F17. No external dependencies.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <functional>
#include <iostream>
#include <vector>
using namespace std;
using E=array<uint8_t,18>; using Perm=E; using Mask=uint32_t;
int m(int x){x%=17;return x<0?x+17:x;}
int inv[17],pw[17][20]; vector<Perm> perms;
void init(){for(int a=0;a<17;a++){pw[a][0]=1;for(int j=1;j<20;j++)pw[a][j]=m(a*pw[a][j-1]);for(int b=1;b<17;b++)if(m(a*b)==1)inv[a]=b;}
 for(int a=0;a<17;a++)for(int b=0;b<17;b++)for(int c=0;c<17;c++)for(int d=0;d<17;d++){
 if(!m(a*d-b*c)||(a?a:b?b:c?c:d)!=1)continue;Perm pi{};for(int t=0;t<18;t++){int n=t==17?a:m(a*t+b),s=t==17?c:m(c*t+d);pi[t]=s?m(n*inv[s]):17;}perms.push_back(pi);}assert(perms.size()==4896);}
Mask pm(Mask v,const Perm&pi){Mask o=0;while(v){int i=__builtin_ctz(v);v&=v-1;o|=1u<<pi[i];}return o;}
E pe(const E&e,const Perm&pi){E o{};for(int i=0;i<18;i++)o[pi[i]]=e[i];return o;}
vector<int> mul(const vector<int>&a,const vector<int>&b,int lim=20){vector<int> c(min(lim,int(a.size()+b.size()-1)));for(int i=0;i<(int)a.size();i++)for(int j=0;j<(int)b.size()&&i+j<(int)c.size();j++)c[i+j]=m(c[i+j]+a[i]*b[j]);return c;}
int ev(const vector<int>&a,int x){int s=0;for(auto i=a.rbegin();i!=a.rend();i++)s=m(s*x+*i);return s;}
int binom(int n,int k){int s=1;for(int i=1;i<=k;i++)s=s*(n-i+1)/i;return s;}
vector<int> taylor(const vector<int>&a,int r,int n){vector<int>b(n);for(int i=0;i<(int)a.size();i++)for(int j=0;j<=i&&j<n;j++)b[j]=m(b[j]+a[i]*m(binom(i,j))*pw[r][i-j]);return b;}
vector<vector<int>> roots(const vector<int>&v){int n=v.size();vector<vector<int>> out;vector<int>a(n);function<void(int)>rec=[&](int k){if(k==n){out.push_back(a);return;}for(int x=0;x<17;x++){a[k]=x;int s=0;for(int i=0;i<=k;i++)s+=a[i]*a[k-i];if(m(s)==v[k])rec(k+1);}};rec(0);return out;}
struct Checker {
 int b,c,h,s,D; E e; vector<int>T,W,Fv,F,rr,mm; vector<vector<int>> eval;array<int,18> transport{};int hf;vector<int>basis; uint64_t pairs=0,kappas=0,crt=0,cubic=0,split=0,high=0,cap=0;
 Checker(E ee,int b_,int s_):b(b_),s(s_),D(17-b),e(ee){c=count_if(e.begin(),e.end(),[](int a){return a>0;});h=b-1-c;assert(h>=3&&h<=8);int r=-1;for(int t=0;t<18;t++)if(e[t]&&(r<0||e[t]<e[r]))r=t;assert(r>=0);for(int t=0;t<18;t++)transport[t]=t;if(r!=17){E f{};for(int t=0;t<18;t++){int u=t==17?0:t==r?17:inv[m(t-r)];transport[t]=u;f[u]=e[t];}e=f;}F={1};for(int r=0;r<17;r++)if(e[r]>1){rr.push_back(r);mm.push_back(e[r]-1);for(int j=1;j<e[r];j++)F=mul(F,{m(-r),1});}hf=F.size()-1;if(e[17]>1){rr.push_back(17);mm.push_back(e[17]-1);}assert(hf+e[17]-1==h);for(int j=0;j<=h+1;j++)if(j!=hf&&j!=hf+1)basis.push_back(j);assert((int)basis.size()==h);
 for(int t=0;t<17;t++)if(!e[t]){T.push_back(t);int w=1;for(int r=0;r<17;r++)w=m(w*pw[m(t-r)][e[r]]);W.push_back(w);Fv.push_back(ev(F,t));assert(w&&Fv.back());}
 // Invert the Hermite evaluation matrix: coefficients -> Taylor jets at repeated crossings.
 vector<vector<int>> a(h,vector<int>(2*h));int row=0;for(int i=0;i<(int)rr.size();i++)for(int k=0;k<mm[i];k++,row++){for(int j=0;j<h;j++){int d=basis[j];if(rr[i]==17)a[row][j]=(d==h+1-k);else if(d>=k)a[row][j]=m(binom(d,k)*pw[rr[i]][d-k]);}a[row][h+row]=1;}assert(row==h);for(int i=0;i<h;i++){int j=i;while(j<h&&!a[j][i])j++;assert(j<h);swap(a[i],a[j]);int z=inv[a[i][i]];for(auto& x:a[i])x=m(x*z);for(int j=0;j<h;j++)if(j!=i){z=a[j][i];for(int k=0;k<2*h;k++)a[j][k]=m(a[j][k]-z*a[i][k]);}}
 // eval[i][k] yields M1 at exclusive site i from CRT jet k (after affine subtraction).
 for(int i=0;i<(int)T.size();i++){vector<int> l(h);for(int k=0;k<h;k++){int q=0;for(int j=0;j<h;j++)q+=pw[T[i]][basis[j]]*a[j][h+k];l[k]=m(m(q)*inv[Fv[i]]);}eval.push_back(l);}
 }
 bool test(vector<int> ex){pairs++;int n=T.size();vector<int> cl;vector<int>C={1};for(int i=0;i<n;i++)if(find(ex.begin(),ex.end(),i)==ex.end()){cl.push_back(i);C=mul(C,{m(-T[i]),1});}int delta=2*h+2-(int)cl.size();if(delta<0)return false;assert(delta<=5);vector<int>Cex,cd;for(int i:ex){Cex.push_back(ev(C,T[i]));assert(Cex.back());}for(int i:cl){int d=1;for(int j:cl)if(i!=j)d=m(d*(T[i]-T[j]));cd.push_back(inv[d]);}
 vector<vector<int>> Ce(rr.size());for(int i=0;i<(int)rr.size();i++)if(rr[i]==17){Ce[i].resize(mm[i]);for(int j=0;j<mm[i];j++)if(j<(int)C.size())Ce[i][j]=C[C.size()-1-j];}else Ce[i]=taylor(C,rr[i],mm[i]);
 vector<vector<int>> lx(ex.size(),vector<int>(cl.size()));for(int j=0;j<(int)ex.size();j++)for(int i=0;i<(int)cl.size();i++)lx[j][i]=m(Cex[j]*inv[m(T[ex[j]]-T[cl[i]])]*cd[i]);
 // Enumerate nonzero kappa up to multiplication by a square, with deg<=delta.
 vector<int>K;for(int deg=0;deg<=delta;deg++){int lim=1;for(int i=0;i<deg;i++)lim*=17;for(int lead:{1,3})for(int code=0;code<lim;code++){K.assign(deg+1,0);K[deg]=lead;int z=code;for(int i=0;i<deg;i++){K[i]=z%17;z/=17;}vector<int>Dx;bool ok=true;for(int j=0;j<(int)ex.size();j++){int i=ex[j];int d=m(ev(K,T[i])*Cex[j]*pw[inv[Fv[i]]][2]);if(!d){ok=false;break;}Dx.push_back(d);}if(!ok)continue;kappas++;
 vector<vector<vector<int>>> choices;for(int j=0;j<(int)rr.size();j++){vector<int>Kjet;if(rr[j]==17){Kjet.resize(mm[j]);for(int k=0;k<mm[j];k++)if(delta-k>=0&&delta-k<(int)K.size())Kjet[k]=K[delta-k];}else Kjet=taylor(K,rr[j],mm[j]);auto v=mul(Kjet,Ce[j],mm[j]);for(auto& x:v)x=m(-x);auto a=roots(v);if(a.empty()){ok=false;break;}choices.push_back(move(a));}if(!ok)continue;
 vector<int> jet(h);function<bool(int,int)> rec=[&](int k,int off){if(k<(int)choices.size()){for(auto &u:choices[k]){copy(u.begin(),u.end(),jet.begin()+off);if(rec(k+1,off+u.size()))return true;}return false;}crt++;
 vector<int> Z(n),Y(n);for(int i=0;i<n;i++){int z=0;for(int j=0;j<h;j++)z+=eval[i][j]*jet[j];Z[i]=m(z);Y[i]=m(Fv[i]*pw[Z[i]][3]);}
 // N3 degree <= h+3, interpolated from clean values. In these two regimes clean count=h+5.
 assert((int)cl.size()==h+5);int sum=0;for(int i=0;i<(int)cl.size();i++)sum+=cd[i]*Y[cl[i]];if(m(sum))return false;cubic++;
 vector<array<int,3>> signed_sites;for(int j=0;j<(int)ex.size();j++){int i=ex[j],v=0;for(int k=0;k<(int)cl.size();k++)v+=lx[j][k]*Y[cl[k]];int M3=m(m(v)*inv[Fv[i]]),D3=m(M3-pw[Z[i]][3]),neg=m(2*inv[3]*D3*inv[Dx[j]]-Z[i]),s1=m(Z[i]+neg),M2=m(pw[Z[i]][2]+Dx[j]);int prod=m((pw[s1][2]-M2-pw[neg][2])*inv[2]);int disc=m(pw[s1][2]-4*prod),sq=0;for(int k=1;k<17;k++)if(pw[k][2]==disc){sq=k;break;}if(!sq)return false;int a=m((s1+sq)*inv[2]),b=m((s1-sq)*inv[2]);assert(a!=b&&a!=neg&&b!=neg);signed_sites.push_back({a,b,neg});}split++;
 for(int j=4;j<=D;j++){vector<int> mom(n);for(int i=0;i<n;i++)mom[i]=pw[Z[i]][j];for(int k=0;k<(int)ex.size();k++){auto p=signed_sites[k];mom[ex[k]]=m(pw[p[0]][j]+pw[p[1]][j]-pw[p[2]][j]);}for(int k=0;k<=D-j;k++){int sum=0;for(int i=0;i<n;i++)sum+=W[i]*pw[T[i]][k]*mom[i];if(m(sum))return false;}}high++;
 vector<array<int,2>> A;for(int i:cl)A.push_back({T[i],Z[i]});for(int k=0;k<(int)ex.size();k++){A.push_back({T[ex[k]],signed_sites[k][0]});A.push_back({T[ex[k]],signed_sites[k][1]});}for(int i=0;i<(int)A.size();i++){int ct[18]={};for(int j=i+1;j<(int)A.size();j++){int t=A[i][0]==A[j][0]?17:m((A[j][1]-A[i][1])*inv[m(A[j][0]-A[i][0])]);if(++ct[t]>=6)return false;}}cap++;return true;};if(rec(0,0))return true;
 }}return false;}
 bool run(){bool yes=false;int n=T.size();for(int i=0;i<n;i++){if(s==1){if(test({i})){yes=true;for(int a:e)cout<<a<<" ";cout<<T[i]<<"\n";}}else for(int j=i+1;j<n;j++)if(test({i,j})){yes=true;for(int a:e)cout<<a<<" ";cout<<T[i]<<" "<<T[j]<<"\n";}}return yes;}
};
int main(int argc,char**argv){init();if(argc>1&&string(argv[1])=="marked"){int x,id=0;while(cin>>x){E e{};e[0]=x;for(int i=1;i<18;i++){cin>>x;e[i]=x;}int a,b;cin>>a>>b;Checker q(e,12,2);a=q.transport[a];b=q.transport[b];assert(a<17&&b<17);int i=find(q.T.begin(),q.T.end(),a)-q.T.begin(),j=find(q.T.begin(),q.T.end(),b)-q.T.begin();assert(i<(int)q.T.size()&&j<(int)q.T.size());bool yes=q.test({i,j});cout<<id++<<" "<<yes<<" "<<q.kappas<<" "<<q.crt<<" "<<q.cubic<<" "<<q.split<<" "<<q.high<<"\n";}return 0;}int b=argc>1?atoi(argv[1]):12,c=argc>2?atoi(argv[2]):8,s=b==12?2:1;assert(b==12||b==13);vector<char>seen(1<<18);uint64_t total=0,surv=0,pairs=0,kappas=0,crt=0,cubic=0,split=0,high=0,cap=0;
 for(Mask u=1<<17;u<1<<18;u++)if(__builtin_popcount(u)==c&&!seen[u]){vector<Perm>stab;for(auto &pi:perms){Mask v=pm(u,pi);seen[v]=1;if(v==u)stab.push_back(pi);}vector<int>r;for(int t=0;t<18;t++)if(u>>t&1)r.push_back(t);E e{};function<void(int,int)>rec=[&](int j,int sum){if(j==c){if(sum)return;for(auto& pi:stab)if(pe(e,pi)<e)return;total++;Checker q(e,b,s);bool yes=q.run();pairs+=q.pairs;kappas+=q.kappas;crt+=q.crt;cubic+=q.cubic;split+=q.split;high+=q.high;cap+=q.cap;if(yes)surv++;return;}for(int k=1;k<=5;k++)if(sum-k>=c-j-1&&sum-k<=5*(c-j-1)){e[r[j]]=k;rec(j+1,sum-k);}e[r[j]]=0;};rec(0,b-1);}
 cerr<<"b="<<b<<" c="<<c<<" total="<<total<<" survivors="<<surv<<" pairs="<<pairs<<" kappa="<<kappas<<" CRT="<<crt<<" cubic="<<cubic<<" split="<<split<<" high="<<high<<" cap="<<cap<<endl;
}
