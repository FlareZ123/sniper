// RUP-check proof hints against independently generated CNF, ignoring input and deletion records.
// Then close any residual by exhaustive binary branching with unit propagation.
#include <algorithm>
#include <cassert>
#include <fstream>
#include <iostream>
#include <sstream>
#include <string>
#include <vector>
using namespace std;
struct RUP {
 vector<vector<int>> clauses,watch; vector<int> unit,trail; vector<signed char> val; int q=0;
 RUP(int n):watch(2*n),val(n+1,0){}
 int ix(int l){return 2*(abs(l)-1)+(l<0);}
 int value(int l){return l>0?val[l]:-val[-l];}
 bool assign(int l){if(value(l))return value(l)>0;val[abs(l)]=l>0?1:-1;trail.push_back(l);return true;}
 void add(vector<int> a){if(a.empty()){unit.push_back(0);return;}if(a.size()==1){unit.push_back(a[0]);return;}int i=clauses.size();watch[ix(a[0])].push_back(i);watch[ix(a[1])].push_back(i);clauses.push_back(move(a));}
 bool prop(){while(q<(int)trail.size()){int l=-trail[q++];auto &ws=watch[ix(l)];size_t i=0;while(i<ws.size()){int id=ws[i];auto &a=clauses[id];if(a[0]!=l)swap(a[0],a[1]);assert(a[0]==l);if(value(a[1])>0){i++;continue;}bool moved=false;for(size_t k=2;k<a.size();k++)if(value(a[k])>=0){swap(a[0],a[k]);watch[ix(a[0])].push_back(id);ws[i]=ws.back();ws.pop_back();moved=true;break;}if(moved)continue;if(!assign(a[1]))return false;i++;}}return true;}
 bool rup(const vector<int>& a){for(int l:trail)val[abs(l)]=0;trail.clear();q=0;for(int l:unit)if(l==0||!assign(l))return true;for(int l:a)if(!assign(-l))return true;return !prop();}
 long long nodes=0;
 bool close(vector<int>& assumptions){nodes++;if(rup(assumptions))return true;int best=0;for(int v=1;v<(int)val.size();v++)if(!val[v]){best=v;break;}if(!best)return false;assumptions.push_back(best);if(!close(assumptions))return false;assumptions.back()=-best;if(!close(assumptions))return false;assumptions.pop_back();return true;}
};
int main(int argc,char**argv){assert(argc==3);ifstream f(argv[1]);assert(f);string t,u;int n,m;f>>t>>u>>n>>m;assert(t=="p"&&u=="cnf"&&n>0&&m>=0);RUP r(n);for(int i=0;i<m;i++){vector<int>a;int l;while(f>>l&&l){assert(abs(l)<=n);a.push_back(l);}assert(f&&l==0);auto b=a;sort(b.begin(),b.end());assert(adjacent_find(b.begin(),b.end())==b.end());r.add(move(a));}assert(!(f>>t));ifstream p(argv[2]);assert(p);string s;long long add=0,del=0,in=0;while(getline(p,s)){if(s.empty())continue;if(s[0]=='i'){in++;continue;}if(s[0]=='d'){del++;continue;}istringstream ss(s);int l;vector<int>a;while(ss>>l&&l){assert(abs(l)<=n);a.push_back(l);}assert(ss&&l==0&&!(ss>>t));auto b=a;sort(b.begin(),b.end());assert(adjacent_find(b.begin(),b.end())==b.end());if(!r.rup(a)){cerr<<"not RUP at addition "<<add<<" : "<<s<<"\n";return 1;}r.add(a);add++;if(add%10000==0)cerr<<add<<"\n";}vector<int>a;if(!r.close(a)){cerr<<"residual SAT\n";return 2;}cout<<"PASS "<<add<<" RUP additions, "<<del<<" ignored deletions, "<<in<<" input records, residual DFS nodes "<<r.nodes<<"\n";}
