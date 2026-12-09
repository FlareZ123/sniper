// Independent certificate verifier. No bitmap or involution-pair traversal.
// A list of distinct lexicographically minimal cycle representatives with
// exact first-return lengths summing to p^2 is a complete partition.
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <map>
#include <string>
#include <vector>
using U=uint64_t;using W=uint32_t;
struct Row{W x,y;U len,nr,ns;};
int main(int argc,char**argv){
 assert(argc==2);constexpr W p=65537;std::ifstream f(argv[1]);assert(f);std::string line;std::getline(f,line);assert(line=="x\ty\tlength\tR_fixed\tS_fixed");
 std::vector<Row> a;Row r;U total=0;std::map<U,U> hist;
 while(f>>r.x>>r.y>>r.len>>r.nr>>r.ns){assert(r.x<p&&r.y<p&&r.len>0&&r.len<=U(p)*p);if(!a.empty())assert(U(a.back().x)*p+a.back().y<U(r.x)*p+r.y);a.push_back(r);total+=r.len;++hist[r.len];}
 assert(f.eof()&&total==U(p)*p&&a.size()==65545&&hist.rbegin()->first==753614&&hist.rbegin()->second==1);
 #pragma omp parallel for schedule(dynamic,32)
 for(size_t i=0;i<a.size();++i){auto s=a[i];W x=s.x,y=s.y;U nr=0,ns=0;
  for(U j=0;j<s.len;++j){assert(x>s.x||(x==s.x&&y>=s.y));assert(j==0||x!=s.x||y!=s.y);nr+=x==y;ns+=(U(2)*y)%p==(U(x)*x+1)%p;W z=(U(y)*y+1+p-x)%p;x=y;y=z;}
  assert(x==s.x&&y==s.y&&nr==s.nr&&ns==s.ns);
 }
 std::cout<<"PASS "<<a.size()<<" distinct canonical first-return cycles, "<<total<<" states\n";
}
