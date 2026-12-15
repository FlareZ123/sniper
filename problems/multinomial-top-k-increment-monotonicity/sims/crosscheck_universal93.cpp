#define main certificate_main
#include "multinomial_r1_universal93.cpp"
#undef main
#include <fstream>
#include <sstream>
#include <set>
int main(int argc,char**argv){for(int n=0;n<N;++n){C[n][0]=C[n][n]=1;for(int k=1;k<n;++k)C[n][k]=C[n-1][k-1]+C[n-1][k];fact[n]=n?fact[n-1]*n:Z(1);}req(argc==2,"file");std::ifstream in(argv[1]);req(bool(in),"input");std::string line;int n=0,t=0,j=0;uint64_t total=0,blocks=0;std::set<Part> seen;while(std::getline(in,line)){std::istringstream ss(line);if(line.rfind("BEGIN ",0)==0){std::string tag;ss>>tag>>n>>t>>j;req(seen.empty(),"block");}else if(line.rfind("END ",0)==0){std::string tag;uint64_t ct,neg;ss>>tag>>ct>>neg;Stats s;Part p;parts(2*t+2+int(j==1),2*t+2+int(j==1),p,t,j==1,s,n);req(seen.size()==ct&&s.pos+s.neg==ct&&s.neg==neg,"counts");total+=ct;blocks++;seen.clear();}else{Part p;for(int k=0;k<n;++k){int a;req(bool(ss>>a),"part");if(a)p.push_back(a);}std::string cs;req(bool(ss>>cs),"coefficient");Z c(cs),d=1;for(int x:p)d*=fact[x];req(Z(str(coeff(p,t,j==1)))*fact[t]*fact[t+1]==c*d,"coefficient mismatch");req(seen.insert(p).second,"duplicate");}}req(seen.empty()&&blocks==40&&total==25156,"complete literal census");std::cout<<"PASS "<<blocks<<" blocks "<<total<<" nonzero coefficients\n";}
