// Exact ternary quartic-ratio endpoint census by quotient dual matrices.
#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
using namespace std;
constexpr int Q=6561,N=6560;
int p3[13],lg[Q],ex[2*N],neg[Q],ei[Q],rc[Q];
uint8_t digs[Q][8],a4[81][81];
vector<uint16_t> at(size_t(Q)*Q);vector<int>E,EP,rat,GL,PG;
int add(int a,int b){return at[size_t(a)*Q+b];}
int sub(int a,int b){return add(a,neg[b]);}
int mul(int a,int b){return a&&b?ex[lg[a]+lg[b]]:0;}
int inv(int a){assert(a);return ex[N-lg[a]];}
int pow3(int a,int j){return a?ex[(int64_t(lg[a])*p3[j])%N]:0;}
int polyX(int a,int mod){int top=a/2187, z=(a%2187)*3, out=0;for(int j=0;j<8;j++){out+=((z%3+3-top*(mod%3)%3)%3)*p3[j];z/=3;mod/=3;}return out;}
int neg4(int a){int r=0;for(int j=0;j<4;j++){r+=(3-a%3)%3*p3[j];a/=3;}return r;}
bool good4(int a){int x=a%3,y=a/3%3,z=a/9%3,w=a/27;return (x*w-y*z)%3!=0;}
void setup(){p3[0]=1;for(int j=1;j<=12;j++)p3[j]=3*p3[j-1];int mod=29;fill(lg,lg+Q,-1);int x=1;for(int j=0;j<N;j++){assert(x&&lg[x]<0);lg[x]=j;ex[j]=ex[N+j]=x;x=polyX(x,mod);}assert(x==1);for(int a=0;a<Q;a++){x=a;for(int j=0;j<8;j++){digs[a][j]=x%3;x/=3;neg[a]+=(3-digs[a][j])%3*p3[j];}}for(int a=0;a<Q;a++)for(int b=0;b<Q;b++){int v=0;for(int j=0;j<8;j++)v+=(digs[a][j]+digs[b][j])%3*p3[j];at[size_t(a)*Q+b]=v;}for(int a=0;a<81;a++){if(good4(a)){GL.push_back(a);if(a<neg4(a))PG.push_back(a);}for(int b=0;b<81;b++){int v=0;for(int j=0;j<4;j++)v+=(digs[a][j]+digs[b][j])%3*p3[j];a4[a][b]=v;}}assert(GL.size()==48&&PG.size()==24);
 E.push_back(0);for(int i=0;i<80;i++)E.push_back(ex[82*i]);sort(E.begin(),E.end());fill(ei,ei+Q,-1);for(int i=0;i<81;i++){ei[E[i]]=i;if(E[i]&&E[i]<neg[E[i]])EP.push_back(E[i]);}assert(EP.size()==40);
 fill(rc,rc+Q,-1);for(int r:E)if(pow3(r,2)!=r&&rc[r]<0){int k=rat.size();rat.push_back(r);for(int a=0;a<3;a++)for(int b=0;b<3;b++)for(int c=0;c<3;c++)for(int d=0;d<3;d++)if((a*d-b*c)%3){int v=mul(add(a,mul(b,r)),inv(add(c,mul(d,r))));assert(rc[v]<0||rc[v]==k);rc[v]=k;}}assert(rat.size()==3);}
using P=array<int,3>;int key(P p){return ei[p[0]]+81*ei[p[1]]+6561*ei[p[2]];}int piv(P p){for(int i=0;i<3;i++)if(p[i])return i;abort();}int ev(P p,int x){int v=0;for(int j=0;j<3;j++)v=add(v,mul(p[j],pow3(x,j)));return v;}bool perm(P p){for(int x:EP)if(!ev(p,x))return false;return true;}P trans(P p,int a,int k){int h=piv(p);for(int j=0;j<3;j++)p[j]=mul(pow3(p[j],k),mul(pow3(a,j),inv(pow3(a,h))));return p;}
struct Job{int p,om,r;};vector<P> ps;vector<Job> jobs;
void makejobs(){vector<uint8_t>seen(81*81*81);int pc=0,cover=0;vector<int>orb;for(int h=0;h<3;h++)for(int a:E)for(int b:E){P p{};p[h]=1;if(h==0){p[1]=a;p[2]=b;}else if(h==1){if(a)continue;p[2]=b;}else if(a||b)continue;if(!perm(p))continue;pc++;if(seen[key(p)])continue;ps.push_back(p);int n=0;for(int k=0;k<4;k++)for(int c:EP){P t=trans(p,c,k);assert(perm(t));if(!seen[key(t)])seen[key(t)]=1,n++;}cover+=n;orb.push_back(n);}assert(pc==3753&&cover==pc&&ps.size()==35);uint64_t total=0;for(int pi=0;pi<(int)ps.size();pi++){P p=ps[pi];int h=piv(p),i=h==0?1:0,j=h==2?1:2;vector<pair<int,int>> stab;for(int k=0;k<8;k++)for(int a:EP)if(trans(p,a,k)==p)stab.push_back({a,k});vector<uint8_t>v(Q*3);int cnt=0;for(int om=1;om<Q;om++)if(ei[om]<0)for(int r=0;r<3;r++)if(!v[3*om+r]){jobs.push_back({pi,om,r});for(auto [a,k]:stab){int o=mul(pow3(om,k),mul(pow3(a,j),inv(pow3(a,i)))),rr=rc[pow3(rat[r],k)];assert(ei[o]<0&&rr>=0);if(!v[3*o+rr])v[3*o+rr]=1,cnt++;}}assert(cnt==6480*3);total+=uint64_t(cnt)*orb[pi];}assert(total==uint64_t(pc)*6480*3&&jobs.size()==228246);}
struct Pt{int x,y;};int det(Pt a,Pt b){return sub(mul(a.x,b.y),mul(a.y,b.x));}
// All rows are ordinary ternary coefficients, least-significant coordinate first.
using Row=array<uint8_t,12>;using Mat=array<Row,4>;
int rref(vector<Row>& a,int n){assert(0<=n&&n<=12);int k=0;for(int j=0;j<n;j++){int i=k;while(i<(int)a.size()&&!a[i][j])i++;if(i==(int)a.size())continue;swap(a[k],a[i]);if(a[k][j]==2)for(int l=0;l<n;l++)a[k][l]=2*a[k][l]%3;for(int h=0;h<(int)a.size();h++)if(h!=k&&a[h][j]){int t=a[h][j];for(int l=0;l<n;l++)a[h][l]=(a[h][l]+6-t*a[k][l])%3;}k++;}return k;}
vector<Row> null8(vector<Row> a){assert(rref(a,8)==6);bool pivot[8]={};int pivs[6];for(int i=0;i<6;i++){int j=0;while(!a[i][j])j++;pivot[j]=1;pivs[i]=j;}vector<Row>out;for(int j=0;j<8;j++)if(!pivot[j]){Row r{};r[j]=1;for(int i=0;i<6;i++)r[pivs[i]]=(3-a[i][j])%3;out.push_back(r);}assert(out.size()==2);return out;}
int dot8(const Row&a,int x){int v=0;for(int j=0;j<8;j++)v+=a[j]*digs[x][j];return v%3;}
Mat mapu(Pt u,const array<Pt,4>& sb,const array<Pt,12>& qb,int r){vector<Row> aa;for(Pt s:sb){int d=det(u,s);for(int z:{d,mul(r,d)}){Row a{};copy(digs[z],digs[z]+8,a.begin());aa.push_back(a);}}auto ker=null8(aa);Mat M{};for(int j=0;j<12;j++){int d=det(u,qb[j]);for(int i=0;i<2;i++){M[i][j]=dot8(ker[i],d);M[2+i][j]=dot8(ker[i],mul(r,d));}}return M;}
int rankmat(const vector<Mat>& maps,const vector<int>& ids){vector<Row>a;for(int id:ids)for(Row r:maps[id])a.push_back(r);return rref(a,12);}
// Return inverse of the coordinate matrix; using explicit 12x24 Gauss-Jordan.
array<Row,12> inverse(array<Row,12>A){uint8_t B[12][24]={};for(int i=0;i<12;i++){copy(A[i].begin(),A[i].end(),B[i]);B[i][12+i]=1;}for(int j=0;j<12;j++){int k=j;while(k<12&&!B[k][j])k++;assert(k<12);for(int l=0;l<24;l++)swap(B[j][l],B[k][l]);if(B[j][j]==2)for(auto &v:B[j])v=2*v%3;for(int i=0;i<12;i++)if(i!=j&&B[i][j]){int t=B[i][j];for(int l=0;l<24;l++)B[i][l]=(B[i][l]+6-t*B[j][l])%3;}}array<Row,12> out{};for(int i=0;i<12;i++)copy(B[i]+12,B[i]+24,out[i].begin());return out;}
// Transform M to coordinates z=A*x, then encode block images for z_j in F3^4.
using Blocks=array<array<uint8_t,81>,3>;
Blocks blockmap(Mat M,const array<Row,12>& invA){Mat T{};for(int i=0;i<4;i++)for(int j=0;j<12;j++){int t=0;for(int k=0;k<12;k++)t+=M[i][k]*invA[k][j];T[i][j]=t%3;}Blocks out{};for(int b=0;b<3;b++)for(int x=0;x<81;x++){int y=0;for(int i=0;i<4;i++){int s=0;for(int k=0;k<4;k++)s+=T[i][4*b+k]*digs[x][k];y+=(s%3)*p3[i];}out[b][x]=y;}return out;}
struct Mask{uint64_t lo,hi;};
Mask operator&(Mask a,Mask b){return {a.lo&b.lo,a.hi&b.hi};}bool any(Mask a){return a.lo||a.hi;}
array<Mask,81> buildmask(const Blocks&B,const vector<int>& cset){array<Mask,81> by{},out{};for(int i=0;i<(int)cset.size();i++){auto &v=by[B[2][cset[i]]];if(i<64)v.lo|=uint64_t(1)<<i;else v.hi|=uint64_t(1)<<(i-64);}for(int t=0;t<81;t++)for(int g:GL){int v=a4[g][neg4(t)];out[t].lo|=by[v].lo;out[t].hi|=by[v].hi;}return out;}
int rank8vals(const vector<int>&z){vector<Row>a;for(int x:z){Row r{};copy(digs[x],digs[x]+8,r.begin());a.push_back(r);}return rref(a,8);}
struct Res{uint64_t jobs=0,triple=0,pairs=0,projective=0,mask_surv=0,partial=0,full=0,outside=0;};
Res runjob(int ji){Job J=jobs[ji];P p=ps[J.p];int h=piv(p),i=h==0?1:0,j=h==2?1:2,r=rat[J.r];auto f=[&](int x){return add(pow3(x,i),mul(J.om,pow3(x,j)));};array<Pt,4> sb;array<Pt,12> qb;for(int k=0;k<4;k++){int e=ex[82*k];sb[k]={ev(p,e),f(e)};qb[k]={mul(e,J.om),0};}for(int k=0;k<8;k++)qb[4+k]={0,p3[k]};vector<Mat> maps;vector<Pt>dirs;for(int x:EP){Pt u={ev(p,x),f(x)};dirs.push_back(u);maps.push_back(mapu(u,sb,qb,r));}
 vector<int>ids{0,1};assert(rankmat(maps,ids)==8);for(int k=2;k<40;k++)if(rankmat(maps,{0,1,k})==12){ids.push_back(k);break;}array<Row,12>A{};int n=0;for(int id:ids)for(Row row:maps[id])A[n++]=row;if(n==8){for(int k=0;k<12&&n<12;k++){Row e{};e[k]=1;vector<Row>v(A.begin(),A.begin()+n);v.push_back(e);if(rref(v,12)==n+1)A[n++]=e;}}assert(n==12);auto invA=inverse(A);vector<Blocks> B;for(int k=0;k<40;k++)if(find(ids.begin(),ids.end(),k)==ids.end())B.push_back(blockmap(maps[k],invA));
 vector<int>cset;if(ids.size()==3)cset=GL;else for(int k=0;k<81;k++)cset.push_back(k);constexpr int CUT=8;array<array<Mask,81>,CUT> masks;for(int k=0;k<CUT;k++)masks[k]=buildmask(B[k],cset);Res res;res.jobs=1;res.triple=ids.size()==3;res.projective=uint64_t(PG.size())*GL.size()*cset.size();
 for(int a:PG)for(int b:GL){res.pairs++;Mask mask{~uint64_t(0),~uint64_t(0)};for(int k=0;k<CUT&&any(mask);k++)mask=mask&masks[k][a4[B[k][0][a]][B[k][1][b]]];for(int part=0;part<2;part++){uint64_t bits=part?mask.hi:mask.lo;while(bits){int id=64*part+__builtin_ctzll(bits);bits&=bits-1;assert(id<(int)cset.size());int c=cset[id];res.mask_surv++;bool ok=true;for(int k=CUT;k<(int)B.size();k++){int x=a4[a4[B[k][0][a]][B[k][1][b]]][B[k][2][c]];if(!good4(x)){ok=false;break;}}if(!ok)continue;res.partial++;int coord[12],out[12]={};for(int k=0;k<4;k++){coord[k]=digs[a][k];coord[4+k]=digs[b][k];coord[8+k]=digs[c][k];}Pt s5{0,0};for(int k=0;k<12;k++){for(int l=0;l<12;l++)out[k]+=invA[k][l]*coord[l];out[k]%=3;for(int z=0;z<out[k];z++){s5.x=add(s5.x,qb[k].x);s5.y=add(s5.y,qb[k].y);}}if(!s5.x)continue;res.outside++;for(Pt u:dirs){vector<int>v;for(Pt s:sb){int d=det(u,s);v.push_back(d);v.push_back(mul(r,d));}int d=det(u,s5);v.push_back(d);v.push_back(mul(r,d));assert(rank8vals(v)==8);}int fail=-1;for(int x:E){Pt u{add(s5.x,ev(p,x)),add(s5.y,f(x))};vector<int>v;for(Pt s:sb){int d=det(u,s);v.push_back(d);v.push_back(mul(r,d));}if(rank8vals(v)!=8){ok=false;fail=x;break;}}
 #pragma omp critical
 {cout<<"FINALIST "<<ji<<" "<<p[0]<<" "<<p[1]<<" "<<p[2]<<" "<<J.om<<" "<<r<<" "<<s5.x<<" "<<s5.y<<" "<<fail;for(Pt s:sb)cout<<" "<<s.x<<" "<<s.y;cout<<"\n";}if(ok){res.full++;
 #pragma omp critical
 {cout<<"WITNESS "<<ji<<" p "<<p[0]<<","<<p[1]<<","<<p[2]<<" om "<<J.om<<" r "<<r<<" s5 "<<s5.x<<","<<s5.y<<"\n";cout.flush();}}}}}return res;}
int main(int argc,char**argv){setup();makejobs();int lo=argc>1?atoi(argv[1]):0,hi=argc>2?atoi(argv[2]):jobs.size();assert(0<=lo&&lo<=hi&&hi<=(int)jobs.size());auto start=chrono::steady_clock::now();vector<Res>out(hi-lo);
 #pragma omp parallel for schedule(dynamic,16)
 for(int k=lo;k<hi;k++)out[k-lo]=runjob(k);
 Res s;for(auto a:out){s.jobs+=a.jobs;s.triple+=a.triple;s.pairs+=a.pairs;s.projective+=a.projective;s.mask_surv+=a.mask_surv;s.partial+=a.partial;s.outside+=a.outside;s.full+=a.full;}cout<<"SUMMARY "<<lo<<" "<<hi<<" jobs "<<s.jobs<<" triple "<<s.triple<<" pairs "<<s.pairs<<" projective "<<s.projective<<" mask_surv "<<s.mask_surv<<" partial "<<s.partial<<" outside "<<s.outside<<" full "<<s.full<<" seconds "<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<"\n";}
