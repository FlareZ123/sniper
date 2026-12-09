#include "width-three-conflict-agent4.hpp"
#include <chrono>
int main(int argc,char**argv){
 if(argc!=2)return 2;
 string s;ifstream f(argv[1]);f>>s;
 if((s.size()!=789&&s.size()!=1131)||!all_of(s.begin(),s.end(),[](char c){return c>='0'&&c<='4';}))return 2;
 Check c(s);bool bad=c.bad(0);
 cout<<"columns="<<s.size()/3<<" vertices="<<s.size()<<" bad="<<bad<<" components="<<c.cc<<" search="<<c.visits<<" bfs="<<c.bfsvis<<" branches="<<c.branches<<"\n";
 return bad;
}
