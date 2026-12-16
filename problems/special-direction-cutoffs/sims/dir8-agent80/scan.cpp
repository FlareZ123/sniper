#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
#include <omp.h>
using namespace std;
constexpr int MAX=132,INF=1<<24;
int p,half;int M[MAX][MAX],P[7][MAX];
int mod(int x){int r=x%p;return r<0?r+p:r;}
int pw(int x,int n){int r=1;while(n){if(n&1)r=r*x%p;x=x*x%p;n/=2;}return r;}
int add(int a,int b){int c=a+b;return c>=p?c-p:c;}
vector<int> reps(int e,const vector<int>&H){vector<int> out;bool seen[MAX]={};for(int a=0;a<p;a++)if(!seen[a]){out.push_back(a);for(int h:H)seen[M[a][P[e][h]]]=true;}return out;}
vector<int> stabil(int e,int b,const vector<int>&H){vector<int> R;for(int h:H)if(!b||P[e][h]==1)R.push_back(h);return R;}
void prepare(){half=p/2;for(int x=0;x<p;x++){for(int y=0;y<p;y++)M[x][y]=x*y%p;for(int d=0;d<=6;d++)P[d][x]=pw(x,d);}}
struct Task{int a,b;vector<int> H;};
void scan(int degree,int slice=0,int nslice=1){
 vector<int> all;for(int h=1;h<p;h++)all.push_back(h);
 vector<Task> tasks;int top=degree-2;
 for(int a:reps(degree,all))if(a){vector<int> H=stabil(degree,a,all);if(top>0)for(int b:reps(top,H))tasks.push_back({a,b,stabil(top,b,H)});else tasks.push_back({a,0,H});}
 int best[MAX];fill(best,best+MAX,INF);uint64_t count=0;
 #pragma omp parallel
 {
 int loc[MAX];fill(loc,loc+MAX,INF);uint64_t lc=0;
 #pragma omp for schedule(dynamic,1)
 for(int id=slice;id<(int)tasks.size();id+=nslice){auto t=tasks[id];int a=t.a,b=t.b;
 int r[MAX],s[MAX],z[MAX];for(int x=0;x<p;x++)r[x]=add(M[a][P[degree][x]],top>0?M[b][P[top][x]]:0);
 auto eval=[&](const int*rr,int lin){
 alignas(64) uint8_t hist[MAX]={};int S=0,V=0;
 for(int x=0;x<p;x++){int h=add(rr[x],M[lin][x]);++hist[h];S+=h;V+=h*h;}
 assert(S%p==0&&V%p==0);int n=S/p,v=V/p;
 for(int c=0;c<p;c++){if(n>=1&&n<=half)loc[n]=min(loc[n],v-n*n);int h=hist[p-1-c];v+=2*n+1-p*h;n+=1-h;}lc++;
 };
 if(degree<=3){eval(r,0);continue;}
 if(degree==4){for(int e:reps(1,t.H))eval(r,e);continue;}
 if(degree==5){for(int d:reps(2,t.H)){auto H=stabil(2,d,t.H);for(int x=0;x<p;x++)s[x]=add(r[x],M[d][P[2][x]]);for(int e:reps(1,H))eval(s,e);}continue;}
 for(int c:reps(3,t.H)){auto H=stabil(3,c,t.H);for(int x=0;x<p;x++)s[x]=add(r[x],M[c][P[3][x]]);
 for(int d:reps(2,H)){auto J=stabil(2,d,H);for(int x=0;x<p;x++)z[x]=add(s[x],M[d][P[2][x]]);if(J.size()==1){for(int e=0;e<p;e++)eval(z,e);}else for(int e:reps(1,J))eval(z,e);}}
 }
 #pragma omp critical
 {count+=lc;for(int n=0;n<MAX;n++)best[n]=min(best[n],loc[n]);}
 }
 cout<<"p "<<p<<" d "<<degree<<" slice "<<slice<<"/"<<nslice<<" bases "<<count<<" mins ";for(int n=1;n<=half;n++)cout<<best[n]<<",";cout<<"\n";
}
int main(int argc,char**argv){assert(argc>=3);p=atoi(argv[1]);assert(p>=17&&p<MAX);prepare();int d=atoi(argv[2]);int sl=argc>3?atoi(argv[3]):0,ns=argc>4?atoi(argv[4]):1;scan(d,sl,ns);return 0;}
