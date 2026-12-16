#define main moment_main
#include "scan.cpp"
#undef main
#include <tuple>
struct Prof{int a,b,c,d,e,f,n,v;};
void profiles(vector<int> caps){
 vector<int> all;for(int h=1;h<p;h++)all.push_back(h);vector<Task> tasks;
 for(int a:reps(6,all))if(a){auto H=stabil(6,a,all);for(int b:reps(4,H))tasks.push_back({a,b,stabil(4,b,H)});}
 vector<Prof> res;uint64_t count=0;
 #pragma omp parallel
 {
 vector<Prof> loc;uint64_t lc=0;
 #pragma omp for schedule(dynamic,1)
 for(int id=0;id<(int)tasks.size();id++){auto t=tasks[id];int a=t.a,b=t.b;
 int r[MAX],s[MAX],z[MAX];for(int x=0;x<p;x++)r[x]=add(M[a][P[6][x]],M[b][P[4][x]]);
 for(int c:reps(3,t.H)){auto H=stabil(3,c,t.H);for(int x=0;x<p;x++)s[x]=add(r[x],M[c][P[3][x]]);
 for(int d:reps(2,H)){auto J=stabil(2,d,H);for(int x=0;x<p;x++)z[x]=add(s[x],M[d][P[2][x]]);
 auto eval=[&](int e){uint8_t hist[MAX]={};int S=0,V=0;
 for(int x=0;x<p;x++){int h=add(z[x],M[e][x]);++hist[h];S+=h;V+=h*h;}
 assert(S%p==0&&V%p==0);int n=S/p,v=V/p;
 for(int f=0;f<p;f++){int w=v-n*n;if(n>=1&&n<=half&&w<=caps[n])loc.push_back({a,b,c,d,e,f,n,w});int h=hist[p-1-f];v+=2*n+1-p*h;n+=1-h;}lc++;};
 if(J.size()==1){for(int e=0;e<p;e++)eval(e);}else for(int e:reps(1,J))eval(e);
 }}}
 #pragma omp critical
 {res.insert(res.end(),loc.begin(),loc.end());count+=lc;}
 }
 sort(res.begin(),res.end(),[](auto a,auto b){return tie(a.n,a.a,a.b,a.c,a.d,a.e,a.f)<tie(b.n,b.a,b.b,b.c,b.d,b.e,b.f);});
 cerr<<"p "<<p<<" bases "<<count<<" canonical profiles "<<res.size()<<endl;
 for(auto q:res)cout<<q.n<<" "<<q.a<<" "<<q.b<<" "<<q.c<<" "<<q.d<<" "<<q.e<<" "<<q.f<<" "<<q.v<<"\n";
}
int main(int argc,char**argv){p=atoi(argv[1]);prepare();vector<int> cap(half+1,-1);assert(argc%2==0);for(int j=2;j<argc;j+=2)cap[atoi(argv[j])]=atoi(argv[j+1]);profiles(cap);return 0;}
