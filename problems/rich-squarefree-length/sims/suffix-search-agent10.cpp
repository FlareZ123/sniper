#include "suffix-fast-agent10.hpp"
#include <iostream>
#include <fstream>
#include <chrono>
#include <functional>
#include <cstdlib>
using namespace std;
uint64_t nodes=0;uint64_t budget=10000000;int best;string answer,base,alphabet;bool done=false;RichState st;int minlen, maxlen;
void dfs(){if(++nodes>budget){done=true;return;}if((int)st.s.size()>best){best=st.s.size();answer=st.s;cerr<<"NEW "<<best<<" nodes "<<nodes<<" tail "<<best-(int)base.size()<<"\n";}
 if((int)st.s.size()==maxlen)return;
 for(char c:alphabet){if(st.append(c)){dfs();st.pop();if(done)return;}}
}
int main(int argc,char**argv){if(argc<3)return 1;ifstream f(argv[1]);string fixed,u,t;getline(f,fixed);getline(f,u);getline(f,t);base=fixed;alphabet=t;sort(alphabet.begin(),alphabet.end());alphabet.erase(unique(alphabet.begin(),alphabet.end()),alphabet.end());int back=stoi(argv[2]);if(argc>=4)budget=stoull(argv[3]);if(argc>=5)maxlen=fixed.size()+u.size()+stoi(argv[4]);else maxlen=fixed.size()+2*t.size();best=fixed.size()+u.size();answer=fixed+u;minlen=max(0,(int)u.size()-back);st.init(fixed+u.substr(0,minlen),false);cerr<<"init "<<st.s.size()<<" alphabet "<<alphabet<<" baseline "<<best<<"\n";dfs();cerr<<"done "<<!done<<" nodes "<<nodes<<" best "<<best<<" tries "<<st.tries<<" rich tries "<<st.rich_tries<<" periods "<<st.period_probes<<"\n";cout<<answer<<"\n";}
