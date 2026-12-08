// Exhaustive restricted quartic-ratio search for U_{2,5}(3)+U_{1,2}(3).
// K=GF(3^8), E=GF(3^4). S0={(x,x^(3^i)+omega*x^(3^j)):x in E}.
// Enumerates s5 outside E x K modulo addition of S0 and ground scalars.
#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
constexpr int q=3,m=8,Q=6561,N=6560;
vector<uint16_t> addtab(size_t(Q)*Q); int neg[Q],lg[Q],ex[2*N],pw[m+1];
int add(int a,int b){return addtab[size_t(a)*Q+b];}
int sub(int a,int b){return add(a,neg[b]);}
int mul(int a,int b){return a&&b?ex[lg[a]+lg[b]]:0;}
int inv(int a){assert(a);return ex[N-lg[a]];}
int power(int a,int k){return k==0?1:a?ex[(int64_t(lg[a])*k)%N]:0;}
int poly_mul(int a,int b,int mod){int c[15]={},aa[8],bb[8];for(int i=0;i<8;i++){aa[i]=a%3;a/=3;bb[i]=b%3;b/=3;}for(int i=0;i<8;i++)for(int j=0;j<8;j++)c[i+j]=(c[i+j]+aa[i]*bb[j])%3;int p[8];for(int i=0;i<8;i++){p[i]=mod%3;mod/=3;}for(int i=14;i>=8;i--)if(c[i])for(int j=0;j<8;j++)c[i-8+j]=(c[i-8+j]+(3-c[i])*p[j])%3;int out=0;for(int i=7;i>=0;i--)out=3*out+c[i];return out;}
int setup(){pw[0]=1;for(int i=1;i<=m;i++)pw[i]=pw[i-1]*3;int mod=0;for(int p=1;p<Q;p++)if(p%3){fill(lg,lg+Q,-1);int x=1,k=0;for(;k<N;k++){if(!x||lg[x]>=0)break;lg[x]=k;ex[k]=x;x=poly_mul(x,3,p);}if(k==N&&x==1){mod=p;break;}}assert(mod);for(int i=0;i<N;i++)ex[N+i]=ex[i];for(int a=0;a<Q;a++){int x=a,s=0;for(int k=0;k<8;k++){s+=(3-x%3)%3*pw[k];x/=3;}neg[a]=s;}for(int a=0;a<Q;a++)for(int b=0;b<Q;b++){int x=a,y=b,z=0;for(int i=0;i<8;i++){z+=((x%3+y%3)%3)*pw[i];x/=3;y/=3;}addtab[size_t(a)*Q+b]=z;}return mod;}
int frank(vector<int> a){int p[8]={},r=0;for(int x:a){for(int i=7;i>=0&&x;i--){int d=x/pw[i]%3;if(!d)continue;if(!p[i]){p[i]=d==1?x:neg[x];r++;break;}x=sub(x,d==1?p[i]:neg[p[i]]);}}return r;}
struct Pair{int x,y;};
Pair pa(Pair a,Pair b){return {add(a.x,b.x),add(a.y,b.y)};}
int det(Pair a,Pair b){return sub(mul(a.x,b.y),mul(a.y,b.x));}
vector<int> span(const vector<int>& a){vector<int>s{0};for(int x:a){int n=s.size();for(int i=0;i<n;i++)s.push_back(add(s[i],x));for(int i=0;i<n;i++)s.push_back(sub(s[i],x));}return s;}
bool ground(int x){return x==0||x==1||x==2;}
int canon(int x){return min(x,neg[x]);}

struct P { array<int,3> c; bool operator==(const P&o) const {return c==o.c;} };
// pkey needs 39 bits, use base-81 subfield-index key instead.
int ei[Q]; vector<int> E,Ep,rs; int rclass[Q];
int key(P p){return ei[p.c[0]]+81*ei[p.c[1]]+81*81*ei[p.c[2]];}
int eval(P p,int x){int y=0;for(int j=0;j<3;j++)y=add(y,mul(p.c[j],power(x,pw[j])));return y;}
int pivot(P p){for(int j=0;j<3;j++)if(p.c[j])return j;abort();}
P transf(P p,int a,int k){int h=pivot(p);P t;for(int j=0;j<3;j++)t.c[j]=mul(power(p.c[j],pw[k]),mul(power(a,pw[j]),inv(power(a,pw[h]))));return t;}
bool perm(P p){for(int x:Ep)if(!eval(p,x))return false;return true;}
struct Job {int p,om,r;};
struct Result {uint64_t total=0,partial=0,full=0,checks=0; array<uint64_t,40> pass{};};
int main(int argc,char**argv){int lo=argc>1?atoi(argv[1]):0,hi=argc>2?atoi(argv[2]):10000000;int mode=argc>3?atoi(argv[3]):0;int mod=setup();cerr<<"mod lower="<<mod<<"\n";
 E.push_back(0);for(int k=0;k<80;k++)E.push_back(ex[82*k]);sort(E.begin(),E.end());fill(ei,ei+Q,-1);for(int j=0;j<81;j++)ei[E[j]]=j;for(int x:E)if(x&&x==canon(x))Ep.push_back(x);assert(Ep.size()==40);
 vector<int> basis{1,ex[82],ex[164],ex[246]};assert(frank(basis)==4);
 fill(rclass,rclass+Q,-1);int ground_deg4=0;
 for(int r:E)if(r&&power(r,9)!=r){ground_deg4++;if(rclass[r]>=0)continue;int cl=rs.size();rs.push_back(r);for(int a=0;a<3;a++)for(int b=0;b<3;b++)for(int c=0;c<3;c++)for(int d=0;d<3;d++)if((a*d-b*c)%3!=0){int den=add(c,mul(d,r));assert(den);int v=mul(add(a,mul(b,r)),inv(den));assert(rclass[v]<0||rclass[v]==cl);rclass[v]=cl;}}
 assert(ground_deg4==72&&rs.size()==3);cerr<<"ratios:";for(int r:rs)cerr<<" "<<r;cerr<<"\n";
 vector<uint8_t> seen(81*81*81);vector<P> ps;int perms=0,covered=0; vector<int> pOrbit;
 for(int h=0;h<3;h++)for(int a:E)for(int b:E){P p{{0,0,0}};p.c[h]=1;if(h==0){p.c[1]=a;p.c[2]=b;}else if(h==1){if(a)continue;p.c[2]=b;}else if(a||b)continue;if(!perm(p))continue;perms++;if(seen[key(p)])continue;ps.push_back(p);int n=0;for(int k=0;k<4;k++)for(int c:Ep){P t=transf(p,c,k);int id=key(t);assert(perm(t));if(!seen[id]){seen[id]=1;n++;}}pOrbit.push_back(n);covered+=n;}
 assert(covered==perms);cerr<<"permutations="<<perms<<" p-orbits="<<ps.size()<<"\n";
 vector<Job> jobs; vector<int> start;uint64_t pairsCovered=0; for(int pi=0;pi<int(ps.size());pi++){P p=ps[pi];int h=pivot(p),i=(h==0?1:0),j=(h==2?1:2);assert(i<j);vector<array<int,2>> stab;for(int k=0;k<8;k++)for(int a:Ep)if(transf(p,a,k)==p)stab.push_back({a,k});assert(!stab.empty());vector<uint8_t> vs(Q*3);start.push_back(jobs.size());int cv=0;for(int om=1;om<Q;om++)if(ei[om]<0)for(int ri=0;ri<3;ri++){int id=3*om+ri;if(vs[id])continue;jobs.push_back({pi,om,ri});for(auto ak:stab){int a=ak[0],k=ak[1];int o=mul(power(om,pw[k]),mul(power(a,pw[j]),inv(power(a,pw[i]))));int rj=rclass[power(rs[ri],pw[k])];assert(ei[o]<0&&rj>=0);int id2=3*o+rj;if(!vs[id2]){vs[id2]=1;cv++;}}}assert(cv==6480*3);pairsCovered+=uint64_t(cv)*pOrbit[pi];cerr<<"P "<<pi<<" coeff "<<p.c[0]<<","<<p.c[1]<<","<<p.c[2]<<" orbit "<<pOrbit[pi]<<" stabilizer "<<stab.size()<<" jobs "<<jobs.size()-start.back()<<"\n";}
 start.push_back(jobs.size());assert(pairsCovered==uint64_t(perms)*6480*3);cerr<<"JOBS "<<jobs.size()<<" expanded "<<pairsCovered<<"\n";if(mode==1)return 0;

 hi=min(hi,int(jobs.size()));assert(0<=lo&&lo<=hi);vector<Result> results(hi-lo);auto st=chrono::steady_clock::now();
 using Bits=unsigned __int128;
 int ea[81][81],es[81][81],em[81][81],eiinv[81],epow[81][3];
 for(int a=0;a<81;a++){if(E[a])eiinv[a]=ei[inv(E[a])];for(int k=0;k<3;k++)epow[a][k]=ei[power(E[a],pw[k])];for(int b=0;b<81;b++){ea[a][b]=ei[add(E[a],E[b])];es[a][b]=ei[sub(E[a],E[b])];em[a][b]=ei[mul(E[a],E[b])];}}
 auto count=[](Bits x){return __builtin_popcountll(uint64_t(x))+__builtin_popcountll(uint64_t(x>>64));};
 #pragma omp parallel for schedule(dynamic,1)
 for(int pi=0;pi<int(ps.size());pi++){
  int first=max(lo,start[pi]),last=min(hi,start[pi+1]);if(first>=last)continue;
  P p=ps[pi];int h=pivot(p),i=(h==0?1:0),j=(h==2?1:2);int pc[3];for(int k=0;k<3;k++)pc[k]=ei[p.c[k]];
  int u[40][3],pv[40];for(int a=0;a<40;a++){int x=ei[Ep[a]];for(int k=0;k<3;k++)u[a][k]=epow[x][k];pv[a]=ei[eval(p,Ep[a])];assert(pv[a]!=ei[0]);}
  for(int ri=0;ri<3;ri++){
   bool any=false;for(int ji=first;ji<last;ji++)if(jobs[ji].r==ri)any=true;if(!any)continue;
   int r=rs[ri],c=mul(sub(power(r,3),r),inv(sub(power(r,9),power(r,3))));
   int ec=ei[c],e1c=ei[add(1,c)];auto qmap=[&](const array<int,3>& v){return ea[es[v[2]][em[e1c][epow[v[1]][1]]]][em[ec][epow[v[0]][2]]];};
   bool J[81]={};int jcount=0;for(int t=0;t<81;t++){int z=qmap({t,t,t});if(!J[z]){J[z]=true;jcount++;}}assert(jcount==9);
   bool Jx[40][81]={};for(int a=0;a<40;a++)for(int z=0;z<81;z++)if(J[z])Jx[a][em[u[a][2]][z]]=true;
   int lam[4]={ei[1],ei[r],ei[add(1,r)],ei[sub(1,r)]};vector<array<uint8_t,4>> vals(81*81);
   for(int a=0;a<81;a++)for(int b=0;b<81;b++){array<int,3> H;H[i]=a;H[j]=b;H[h]=es[ei[0]][ea[em[pc[i]][a]][em[pc[j]][b]]];for(int l=0;l<4;l++){array<int,3> V;for(int k=0;k<3;k++)V[k]=em[lam[l]][H[k]];vals[a*81+b][l]=qmap(V);}}
   // mask[(direction, y2 offset, h_i)] is the set of y2 making Q(lambda H) avoid x^(q^2)J for all nonzero projective lambda in D.
   vector<Bits> masks(size_t(40)*81*81);
   for(int a=0;a<40;a++)for(int hi0=0;hi0<81;hi0++)for(int hj0=0;hj0<81;hj0++){auto v=vals[hi0*81+hj0];if(Jx[a][v[0]]||Jx[a][v[1]]||Jx[a][v[2]]||Jx[a][v[3]])continue;for(int off=0;off<81;off++)masks[(a*81+off)*81+hi0]|=(Bits(1)<<es[off][hj0]);}
   for(int ji=first;ji<last;ji++){
    Job job=jobs[ji];if(job.r!=ri)continue;int om=job.om;int omc=power(om,pw[4]);int B=ei[add(om,omc)],A=ei[neg[mul(om,omc)]];assert(A>=0&&B>=0&&add(E[A],mul(E[B],om))==mul(om,om));
    Result &res=results[ji-lo];res.total=40*Q;
    for(int b0:Ep){int b=ei[b0],offi[40],offj[40];for(int a=0;a<40;a++){int t=em[b][eiinv[pv[a]]];offi[a]=em[t][em[A][u[a][j]]];offj[a]=em[t][ea[u[a][i]][em[B][u[a][j]]]];}
     for(int y1=0;y1<81;y1++){Bits alive=(Bits(1)<<81)-1;int a=0;for(;a<40;a++){alive&=masks[(a*81+offj[a])*81+es[offi[a]][y1]];if(!alive)break;res.pass[a]+=count(alive);}if(a<40)continue;
      for(int y2=0;y2<81;y2++)if((alive>>y2)&1){res.partial++;Pair v5{mul(b0,om),add(E[y1],mul(om,E[y2]))};auto f=[&](int x){return add(power(x,pw[i]),mul(om,power(x,pw[j])));};vector<Pair> sb;for(int x:basis)sb.push_back({eval(p,x),f(x)});bool valid=true;for(int x:E){Pair u0=pa(v5,{eval(p,x),f(x)});vector<int> z;for(Pair v:sb){int d=det(u0,v);z.push_back(d);z.push_back(mul(r,d));}res.checks++;if(frank(z)!=8){valid=false;break;}}
       if(valid){res.full++;
        #pragma omp critical
        {cout<<"WITNESS job "<<ji<<" p "<<p.c[0]<<","<<p.c[1]<<","<<p.c[2]<<" omega "<<om<<" ratio "<<r<<" s5 "<<v5.x<<" "<<v5.y<<"\n";for(Pair v:sb)cout<<v.x<<","<<v.y<<" ";cout<<v5.x<<","<<v5.y<<"\n";cout.flush();}
       }
      }
     }
    }
   }
  }
  #pragma omp critical
  {cerr<<"P_DONE "<<pi<<" jobs "<<first<<" "<<last<<"\n";}
 }
 Result sum;for(Result &res:results){sum.total+=res.total;sum.partial+=res.partial;sum.full+=res.full;sum.checks+=res.checks;for(int a=0;a<40;a++)sum.pass[a]+=res.pass[a];}assert(sum.total==uint64_t(hi-lo)*40*Q);cout<<"SUMMARY "<<lo<<" "<<hi<<" total "<<sum.total<<" partial "<<sum.partial<<" full "<<sum.full<<" checks "<<sum.checks<<"\nPASS_COUNTS";for(auto v:sum.pass)cout<<" "<<v;cout<<"\n";cerr<<"seconds "<<chrono::duration<double>(chrono::steady_clock::now()-st).count()<<"\n";
}
