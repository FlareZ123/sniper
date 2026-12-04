#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <string>
#include <unordered_map>
#include <vector>
using namespace std;
struct Solver {
 vector<int> p, st, en;
 unordered_map<string,uint8_t> seen;
 uint64_t edges=0;
 bool cycle(const string& initial) {
  struct Frame {string x; int next;};
  vector<Frame> stack{{initial,0}}; seen[initial]=1;
  while(!stack.empty()) {
   auto &f=stack.back();
   if(f.next==(int)st.size()) {seen[f.x]=2;stack.pop_back();continue;}
   int g=f.next++, i=st[g];
   if(f.x[i]!=0) continue;
   string y=f.x;
   for(char &v:y) if(v) --v;
   y[i]=p[i]-1; sort(y.begin()+i,y.begin()+en[g]);
   ++edges;
   auto it=seen.find(y);
   if(it!=seen.end()) {if(it->second==1)return true;continue;}
   seen.emplace(y,1); stack.push_back({move(y),0});
  }
  return false;
 }
 Solver(vector<int> a):p(move(a)) {
  sort(p.begin(),p.end());for(int i=0;i<(int)p.size();) {int j=i+1;while(j<(int)p.size()&&p[j]==p[i])++j; st.push_back(i);en.push_back(j);i=j;}
  for(int x:p)assert(x<=128);
 }
};
int main(int argc,char**argv){
 int cap=argc>1?stoi(argv[1]):10;uint64_t cases=0,states=0,edges=0;
 for(int n=3;n<=cap;++n)for(int s=1;s+2<=n;++s)for(int t=1;t<n;++t){
  int E=n-(s+1)*t;if(E<=0||E>=t)continue;
  int G=n+s*t;
  for(int d=0;E+(s==1?3:2)*d<t;++d){
   vector<int> p(s,n-t);p.resize(n-2,n);p.push_back(n+1);p.push_back(G-d);
   Solver q(p);bool cover=q.cycle(string(n,0));
   cout<<n<<" "<<s<<" "<<t<<" "<<E<<" "<<d<<" "<<q.seen.size()<<" "<<q.edges<<" "<<cover<<endl;
   if(cover){cerr<<"FAIL\n";return 1;} ++cases;states+=q.seen.size();edges+=q.edges;
  }
 }
 cout<<"PASS "<<cases<<" negative boundary cases, "<<states<<" states, "<<edges<<" edges\n";
 uint64_t paircases=0,pairstates=0,pairedges=0;
 for(int n=4;n<=cap;++n)for(int t=1;t<n;++t){
  int E=n-3*t;if(E<=0||E>t)continue;
  int P=n+n/2;
  for(int bad=0;bad<=1;++bad){
   vector<int> p(2,n-t);p.resize(n-2,n);p.push_back(bad?n+1:P);p.push_back(P+bad);
   Solver q(p);bool cover=q.cycle(string(n,0));
   cout<<"pair "<<n<<" "<<t<<" "<<E<<" "<<P+bad<<" "<<q.seen.size()<<" "<<q.edges<<" "<<cover<<endl;
   if(cover==bool(bad)){cerr<<"FAIL pair\n";return 1;}
   ++paircases;pairstates+=q.seen.size();pairedges+=q.edges;
  }
 }
 cout<<"PASS "<<paircases<<" exact pair boundary cases, "<<pairstates<<" states, "<<pairedges<<" edges\n";
}
