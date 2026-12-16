#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <string>
#include <vector>
using namespace std;
// The fourteen-image compatible family of Agent 16.
const vector<string> words={
"01210212021012021201210", "012102120210201021201210", "0121021202102012021201210", "01210212021020121021201210", "0121021201210", "012102010212021012021201210", "0121020102120210121021201210", "01210201021201210212010201210", "012102010212012102012021201210", "0121021201020120210201021201210", "01210212021020102101201021201210", "012102010212021012102012021201210", "0121020102120121020120212010201210", "01210201021201210212021012021201210"};
vector<string> sf[32];
bool suffix_ok(const string& s){int n=s.size();for(int d=1;2*d<=n;d++)if(s.compare(n-2*d,d,s,n-d,d)==0)return false;return true;}
void generate(int n){sf[0]={""};for(int k=1;k<=n;k++)for(string s:sf[k-1])for(char c='0';c<='2';c++){s+=c;if(suffix_ok(s))sf[k].push_back(s);s.pop_back();}}
struct Pattern{
 int count, offset[3], want, allowed[3][3]{};
 Pattern(int d,int e){
  count=1+(d>0)+(e>0);offset[0]=0;offset[1]=d;offset[2]=d+e;want=0;
  for(int y=0;y<(count>=2?3:1);y++)for(int z=0;z<(count>=3?3:1);z++){
   if(d==1&&y==0)continue;
   if(e==1&&y==z)continue;
   int m=1<<(3*y+z);want|=m;allowed[0][0]|=m;allowed[1][y]|=m;allowed[2][z]|=m;
  }
 }
};
int reachable(const string& src,int D,int B,const Pattern& p){
 int last=D+p.offset[p.count-1];array<int,512> dp{},next{};
 assert(last+B+2<512);dp[0]=p.want;int answer=0;
 for(char a:src){
  next.fill(0);
  for(int s=0;s<=last;s++)if(dp[s])for(const auto& w:words){
   int end=s+w.size(),mask=dp[s];
   for(int k=0;k<p.count;k++){
    int pos=D+p.offset[k];
    if(s<=pos&&pos<end){int c=(a-'0'+w[pos-s]-'0')%3;mask&=p.allowed[k][c];}
   }
   if(!mask)continue;
   if(end>last){if(end<=last+1+B)answer|=mask;}
   else next[end]|=mask;
  }
  if((answer&p.want)==p.want)return answer;
  dp=next;
 }
 return answer;
}
uint64_t cases=0;
bool check(int G,int B,int d,int e){
 Pattern p(d,e);
 for(int D=G-B-1;D<G-B-1+13;D++){
  int n=(D+d+e+13)/13;assert(n<32&&!sf[n].empty());
  for(const auto& src:sf[n]){
   cases++;
   if((reachable(src,D,B,p)&p.want)!=p.want){
    cerr<<"Failure: "<<G<<" "<<D<<" "<<d<<" "<<e<<" "<<src<<"\n";return false;
   }
  }
 }
 return true;
}
int main(){
 constexpr int B=12;
 generate((100-B-1+12+44+28+13)/13);
 uint64_t before=cases;
 if(!check(29,B,0,0)) return 1;
 cout<<"single context/start checks: "<<cases-before<<"\n";
 before=cases;
 for(int d=1;d<=28;d++) if(!check(45,B,d,0)) return 2;
 cout<<"pair context/start checks: "<<cases-before<<"\n";
 before=cases;
 for(int d=1;d<=44;d++)for(int e=1;e<=28;e++)if(!check(100,B,d,e))return 3;
 cout<<"triple context/start checks: "<<cases-before<<"\n";
 cout<<"total: "<<cases<<"\n";
}
