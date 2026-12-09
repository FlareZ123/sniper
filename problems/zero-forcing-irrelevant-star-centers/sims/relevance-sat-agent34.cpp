#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <random>
#include <set>
#include <vector>
using namespace std;
using U=uint64_t;
struct Instance { int n; vector<vector<int>> clauses; };
struct Matrix { int q; vector<U> rows; };
U bit(int j){assert(j>=0 && j<64);return U(1)<<j;}
int pop(U x){return __builtin_popcountll(x);}
int literal_col(int l){return 1+4*(abs(l)-1)+(l<0?2:0);}
Matrix make_matrix(const Instance &I,bool priority=true) {
  Matrix M{1+4*I.n+5*(int)I.clauses.size(),{}};
  for(int i=0;i<I.n;i++) {int t=1+4*i,f=t+2;
    M.rows.push_back(bit(t)|bit(t+1)); M.rows.push_back(bit(f)|bit(f+1));
    M.rows.push_back(bit(0)|bit(t)|bit(f));
  }
  for(int j=0;j<(int)I.clauses.size();j++){
    int s=1+4*I.n+5*j,p=s+1,q=s+2,a=s+3,b=s+4;
    M.rows.push_back(bit(0)|bit(s)); M.rows.push_back(bit(s)|bit(p)|bit(q)); M.rows.push_back(bit(q)|bit(a)|bit(b));
    vector<int> ps{p,a,b};
    for(int k=0;k<3;k++){
      int t=literal_col(I.clauses[j][k]); M.rows.push_back(bit(ps[k])|bit(t)|bit(t+1));
      if(priority) for(int h=0;h<k;h++){int f=literal_col(-I.clauses[j][h]);M.rows.push_back(bit(ps[k])|bit(f)|bit(f+1));}
    }
  }
  return M;
}
bool sat(const Instance&I,int A){for(auto C:I.clauses){bool ok=false;for(int l:C)ok|=(((A>>(abs(l)-1))&1)==(l>0));if(!ok)return false;}return true;}
int count_sat(const Instance&I){int k=0;for(int A=0;A<(1<<I.n);A++)k+=sat(I,A);return k;}
bool stopping(const Matrix&M,U A){for(U r:M.rows) if(pop(r&A)==1)return false;return true;}
// Exact independent brute force: enumerate all nonempty subsets, and compare
// to the complete family of inclusion-minimal stopping sets seen earlier.
vector<U> minimal_stopping(const Matrix&M){vector<U> out;for(U A=1;A<bit(M.q);A++){
  if(!stopping(M,A))continue;
  bool minimal=true;for(U B:out) if((A&B)==B){minimal=false;break;}
  if(minimal)out.push_back(A);
}return out;}
vector<U> expected(const Instance&I){vector<U> out;for(int i=0;i<I.n;i++)out.push_back(U(15)<<(1+4*i));
 for(int A=0;A<(1<<I.n);A++) if(sat(I,A)){
   U w=1;for(int i=0;i<I.n;i++)w|=U(3)<<(1+4*i+(((A>>i)&1)?0:2));
   for(int j=0;j<(int)I.clauses.size();j++){
     int s=1+4*I.n+5*j;w|=bit(s);int k=0;for(;k<3;k++){int l=I.clauses[j][k];if((((A>>(abs(l)-1))&1)==(l>0)))break;}
     assert(k<3);if(k==0)w|=bit(s+1);else w|=bit(s+2)|bit(s+2+k);
   }
   out.push_back(w);
 }
 sort(out.begin(),out.end());return out;
}
vector<vector<int>> graph(const Matrix&M,bool split,int clones=2){
 int q=M.q, N=q+clones*M.rows.size();vector<vector<int>> g(N);
 auto edge=[&](int a,int b){g[a].push_back(b);g[b].push_back(a);};
 if(split)for(int a=0;a<q;a++)for(int b=a+1;b<q;b++)edge(a,b);
 for(int r=0;r<(int)M.rows.size();r++)for(int k=0;k<clones;k++)for(int c=0;c<q;c++)if(M.rows[r]&bit(c))edge(c,q+r*clones+k);
 return g;
}
vector<char> closure(const vector<vector<int>>&g,U white){
 int N=g.size();vector<char> blue(N,1);for(int i=0;i<N&&i<64;i++)if(white&bit(i))blue[i]=0;
 bool change=true;while(change){change=false;for(int i=0;i<N;i++)if(blue[i]){int k=0,v=-1;for(int j:g[i])if(!blue[j]){k++;v=j;}if(k==1){blue[v]=1;change=true;}}}return blue;
}
bool zf(const vector<vector<int>>&g,U white){auto b=closure(g,white);return find(b.begin(),b.end(),0)==b.end();}
bool min_fort_via_forcing(const vector<vector<int>>&g,U F){
 if(!F)return false;
 auto b=closure(g,F);for(int j=0;j<(int)g.size()&&j<64;j++)if((F&bit(j))&&b[j])return false;
 for(int j=0;j<64;j++)if(F&bit(j))if(!zf(g,F^bit(j)))return false;
 return true;
}
long long matrix_count=0, graph_count=0, certificates=0;
void check(const Instance&I,bool brute=true){
 Matrix M=make_matrix(I);auto E=expected(I);assert((int)E.size()==I.n+count_sat(I));
 if(brute){auto A=minimal_stopping(M);assert(A==E);matrix_count++;}
 for(bool split:{false,true}){auto g=graph(M,split);for(auto A:E){assert(min_fort_via_forcing(g,A));certificates++;}graph_count++;
 // Independently enumerate clique/column-only minimal forts on the tiniest graphs using ordinary closure.
 if(M.q<=10){vector<U>A;for(U x=1;x<bit(M.q);x++)if(min_fort_via_forcing(g,x))A.push_back(x);assert(A==E);}
 }
}
int main(){
 // Exhaust all one-variable formulas with at most two ordered 3-clauses,
 // including repeated literals, contradictory clauses, and tautologies.
 vector<vector<int>> C;for(int a:{1,-1})for(int b:{1,-1})for(int c:{1,-1})C.push_back({a,b,c});
 check({1,{}});for(auto a:C){check({1,{a}});for(auto b:C)check({1,{a,b}});}
 // Deterministic two-variable and larger witness tests.
 mt19937 gen(341387);for(int k=0;k<80;k++){
  Instance I{2,{}};int m=1+(k%2);for(int j=0;j<m;j++){vector<int>a;for(int t=0;t<3;t++){int l=1+gen()%2;a.push_back((gen()%2)?l:-l);}I.clauses.push_back(a);}check(I);
 }
 for(int k=0;k<100;k++){Instance I{3+(k%3),{}};int m=2+(k%5);for(int j=0;j<m;j++){vector<int>a;for(int t=0;t<3;t++){int l=1+gen()%I.n;a.push_back((gen()%2)?l:-l);}I.clauses.push_back(a);}check(I,false);}
 cout<<"PASS "<<matrix_count<<" exhaustive stopping-set families; "<<graph_count<<" split/bipartite instances; "<<certificates<<" literal forcing minimal-fort certificates.\n";
}
