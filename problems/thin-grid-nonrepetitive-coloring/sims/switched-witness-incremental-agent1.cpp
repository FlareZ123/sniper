#include "width-three-conflict-agent4.hpp"
#include <chrono>
int main(int argc,char**argv){
 if(argc!=4)return 2;string seed,w;ifstream f(argv[1]),g(argv[2]);f>>seed;g>>w;int base=atoi(argv[3]);
 if(w.size()%3||seed.size()%3||base<1||3*base>(int)seed.size()||w.substr(0,3*base)!=seed.substr(0,3*base)||!all_of(w.begin(),w.end(),[](char c){return c>='0'&&c<='4';}))return 2;
 // The seed must have a separate exact certificate. This program proves every successive extension.
 vector<int> end;int n=w.size()/3;
 for(int i=base;i+2<n;i++){char x=w[3*i],a=w[3*i+1],b=w[3*i+7];if((x=='3'||x=='4')&&w[3*i+2]==x&&w[3*i+6]==x&&w[3*i+8]==x&&w[3*i+4]==x&&((a<'2')!=(b<'2')))end.push_back(i+1);}
 if(end.empty()||end.back()!=n)end.push_back(n);
 int start=base;long long cc=0,vis=0,bfs=0,branches=0;
 for(int e:end){Check c(w.substr(0,3*e));if(c.bad(3*start)){cerr<<"BAD "<<start<<" "<<e<<"\n";return 1;}cc+=c.cc;vis+=c.visits;bfs+=c.bfsvis;branches+=c.branches;cout<<"PASS "<<start<<" -> "<<e<<" components="<<c.cc<<" search="<<c.visits<<" bfs="<<c.bfsvis<<" branches="<<c.branches<<endl;start=e;}
 cout<<"PASS all "<<end.size()<<" extensions from "<<base<<" to "<<n<<" components="<<cc<<" search="<<vis<<" bfs="<<bfs<<" branches="<<branches<<endl;
}
