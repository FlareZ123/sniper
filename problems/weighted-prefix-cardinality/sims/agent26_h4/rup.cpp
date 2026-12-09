// Independent reverse-unit-propagation checker. Deletions are safely ignored.
#include <algorithm>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <sstream>
#include <stdexcept>
#include <string>
#include <vector>
using namespace std;
struct Checker {
 int n; vector<vector<int>> clauses,watch; vector<int> unit,trail; vector<int8_t> val; bool empty=false;
 explicit Checker(int n):n(n),watch(2*n+2),val(n+1){}
 int idx(int x) const {return 2*abs(x)+(x<0);}
 int value(int x) const{return x>0?val[x]:-val[-x];}
 bool put(int x){if(value(x)<0)return false;if(!value(x)){val[abs(x)]=x>0?1:-1;trail.push_back(x);}return true;}
 bool normalize(vector<int>& c)const{
  for(int x:c)if(!x||abs((long long)x)>n)throw runtime_error("invalid literal");
  sort(c.begin(),c.end());c.erase(unique(c.begin(),c.end()),c.end());
  for(int x:c)if(binary_search(c.begin(),c.end(),-x))return true;
  return false;
 }
 void add(vector<int> c){if(normalize(c))return;if(c.empty()){empty=true;return;}if(c.size()==1){unit.push_back(c[0]);return;}
  int id=clauses.size();watch[idx(c[0])].push_back(id);watch[idx(c[1])].push_back(id);clauses.push_back(move(c));}
 bool rup(vector<int> c){
  if(normalize(c)||empty)return true;
  for(int x:trail)val[abs(x)]=0;
  trail.clear();
  for(int x:unit)if(!put(x))return true;
  for(int x:c)if(!put(-x))return true;
  for(size_t h=0;h<trail.size();++h){
   int f=-trail[h];auto &W=watch[idx(f)];size_t j=0;
   while(j<W.size()){
    int id=W[j];auto &d=clauses[id];
    if(d[0]==f)swap(d[0],d[1]);
    if(d[1]!=f)throw runtime_error("broken watcher");
    int a=d[0];if(value(a)>0){++j;continue;}
    size_t k=2;while(k<d.size()&&value(d[k])<0)++k;
    if(k<d.size()){
     swap(d[1],d[k]);watch[idx(d[1])].push_back(id);W[j]=W.back();W.pop_back();continue;
    }
    if(!put(a))return true;
    ++j;
   }
  }
  return false;
 }
};
vector<int> parse_clause(istringstream &s,int n){vector<int> c;long long x;bool ended=false;while(s>>x){if(x==0){ended=true;break;}if(x < -n || x > n)throw runtime_error("literal out of range");c.push_back((int)x);}string extra;if(!ended||s>>extra)throw runtime_error("invalid clause line");return c;}
int main(int argc,char**argv){try{
 if(argc!=3)throw runtime_error("usage: rup input.cnf proof.drup");
 ifstream f(argv[1]);ifstream p(argv[2]);if(!f||!p)throw runtime_error("missing file");
 string line,tag,format;int n=-1,m=-1;while(getline(f,line)){if(line.empty()||line[0]=='c')continue;istringstream s(line);s>>tag>>format>>n>>m;if(tag!="p"||format!="cnf"||n<0||m<0)throw runtime_error("bad header");break;}
 if(n<0)throw runtime_error("no header");
 Checker ck(n);int loaded=0;while(getline(f,line)){if(line.empty()||line[0]=='c')continue;istringstream s(line);ck.add(parse_clause(s,n));++loaded;}if(loaded!=m)throw runtime_error("clause count mismatch");
 long long additions=0,deletions=0;while(getline(p,line)){
  if(line.empty()||line[0]=='c')continue;
  if(line[0]=='d'){istringstream s(line.substr(1));parse_clause(s,n);++deletions;continue;}
  istringstream s(line);auto c=parse_clause(s,n);++additions;
  if(!ck.rup(c))throw runtime_error("non-RUP addition at "+to_string(additions));
  if(c.empty()){cout<<"VERIFIED RUP "<<additions<<" additions "<<deletions<<" deletions\n";return 0;}
  ck.add(move(c));
 }
 throw runtime_error("no verified empty clause");
 }catch(const exception &e){cerr<<e.what()<<'\n';return 1;}}
