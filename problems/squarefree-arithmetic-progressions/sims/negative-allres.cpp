// Recompute all exact maxima in negative-allres.dat (no node or depth cutoffs).
#include <algorithm>
#include <cstdint>
#include <cstring>
#include <fstream>
#include <iostream>
#include <numeric>
#include <sstream>
#include <stdexcept>
#include <string>
#include <vector>
using namespace std;
int p,q,md,bound;string w,qs;vector<string>ps;uint64_t nodes;
bool ok(const string&s){int n=s.size();for(int d=1;2*d<=n;++d)if(s[n-1]==s[n-1-d]&&memcmp(s.data()+n-2*d,s.data()+n-d,d)==0)return false;return true;}
void dfs(){
    int n=w.size();++nodes;md=max(md,n);
    if(n>bound)throw runtime_error("claimed bound exceeded");
    for(char c='0';c<='2';++c){
        if(n==0&&c!='0')continue;if(n==1&&c!='1')continue;
        w+=c;auto&t=ps[n%p];t+=c;if(n%q==0)qs+=c;
        if(ok(w)&&ok(t)&&(n%q||ok(qs)))dfs();
        w.pop_back();t.pop_back();if(n%q==0)qs.pop_back();
    }
}
int main(int argc,char**argv){
    ifstream in(argc>1?argv[1]:"negative-allres.dat");if(!in)throw runtime_error("missing data file");
    string line,entry;int count=0;uint64_t total=0;
    while(getline(in,line)){istringstream row(line);row>>p;
        while(row>>entry){size_t k=entry.find(':');q=stoi(entry.substr(0,k));bound=stoi(entry.substr(k+1));if(gcd(p,q)!=1)throw runtime_error("noncoprime pair");
            w.clear();qs.clear();ps.assign(p,{});nodes=0;md=0;dfs();
            if(md!=bound)throw runtime_error("wrong exact maximum");
            ++count;total+=nodes;cout<<p<<" "<<q<<" "<<md<<" "<<nodes<<'\n';
        }
    }
    if(count!=264||total!=55497424)throw runtime_error("census mismatch");
    cout<<"Verified "<<count<<" exact maxima, "<<total<<" normalized prefixes\n";
}
