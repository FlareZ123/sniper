#define main solver_main
#include "rho_schur17.cpp"
#undef main
#include <numeric>
#include <random>
// Deliberately independent: enumerate whole orders, deletion masks, all diagonals.
int brute(const vector<U>& o){int n=o.size(),best=n;vector<int> p(n);iota(p.begin(),p.end(),0);do{U back[N]={};for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)if(!(o[p[i]]>>p[j]&1)){back[p[i]]|=1u<<p[j];back[p[j]]|=1u<<p[i];}for(U R=(1u<<n)-1;;R=(R-1)&((1u<<n)-1)){int d=n-pc(R);if(d<best){for(U diag=R;;diag=(diag-1)&R){vector<U>a;for(U r=R;r;r&=r-1){int v=low(r);a.push_back((back[v]&R)|(diag&(1u<<v)));}best=min(best,d+gf_rank(a));if(!diag)break;}}if(!R)break;}if(!best)return 0;}while(next_permutation(p.begin(),p.end()));return best;}
vector<U> tour(int n,U m){vector<U>o(n);int k=0;for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)if(m>>k++&1)o[i]|=1u<<j;else o[j]|=1u<<i;return o;}
void check(const vector<U>&o,int b){for(int k=max(0,b-1);k<=b;k++){Solver s;bool x=s.visit(fromOut(o),k);assert(!s.interrupted&&x==(k>=b));if(x)verify(o,s.path,k);}}
int main(){for(int n=1;n<=5;n++){U count=1u<<(n*(n-1)/2);for(U m=0;m<count;m++){auto o=tour(n,m);check(o,brute(o));}cout<<"all "<<count<<" labelled tournaments n="<<n<<" agree\n";}mt19937 r(17);for(int i=0;i<32;i++){auto o=tour(6,r());check(o,brute(o));}cout<<"32 n=6 samples agree\n";check({300,373,144,358,361,388,37,347,68},4);cout<<"A47 strict nine witness: exact rho=4\n";return 0;}
