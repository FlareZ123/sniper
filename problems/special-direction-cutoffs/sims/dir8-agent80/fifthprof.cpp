#define main moment_main
#include "scan.cpp"
#undef main
#include <tuple>
int main(int argc,char**argv){p=atoi(argv[1]);prepare();int n0=atoi(argv[2]),n1=atoi(argv[3]),m=atoi(argv[4]);vector<int> H;for(int a=1;a<p;a++)H.push_back(a);uint64_t total=0;
 for(int a:reps(5,H))if(a){auto A=stabil(5,a,H);for(int b:reps(3,A)){auto B=stabil(3,b,A);int r[MAX],s[MAX];for(int x=0;x<p;x++)r[x]=add(M[a][P[5][x]],M[b][P[3][x]]);for(int c:reps(2,B)){auto C=stabil(2,c,B);for(int x=0;x<p;x++)s[x]=add(r[x],M[c][P[2][x]]);for(int d:reps(1,C)){uint8_t hist[MAX]={};int S=0,V=0;for(int x=0;x<p;x++){int h=add(s[x],M[d][x]);++hist[h];S+=h;V+=h*h;}assert(S%p==0&&V%p==0);int n=S/p,v=V/p;for(int e=0;e<p;e++){int w=v-n*n;if(n>=n0&&n<=n1&&w<=n*(p-n)-7*m){cout<<n<<" "<<a<<" "<<b<<" "<<c<<" "<<d<<" "<<e<<" "<<w<<"\n";total++;}int h=hist[p-1-e];v+=2*n+1-p*h;n+=1-h;}}}}}
 cerr<<"total="<<total<<endl;return 0;}
