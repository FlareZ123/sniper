#include "suffix-fast-agent10.hpp"
#include <iostream>
using namespace std;
uint64_t visits=0;RichState a,b;int m,lim;
void go(int k){++visits;if((int)a.s.size()>=lim)return;for(int c=0;c<min(k+1,m);c++){char x='!'+c;bool ok=a.append(x),old=b.append(x,true,true);if(ok!=old){cerr<<"MISMATCH "<<a.s<<" "<<b.s<<" append "<<x<<"\n";abort();}if(ok){go(max(k,c+1));a.pop();b.pop();}}}
int main(int argc,char**argv){if(argc!=3)return 1;m=stoi(argv[1]);lim=stoi(argv[2]);go(0);cout<<"PASS nodes "<<visits<<" candidates "<<a.tries<<" rich "<<a.rich_tries<<" new probes "<<a.period_probes<<" old probes "<<b.old_probes<<"\n";}
