// Independent suffix-comparison replay: g++ -O3 -std=c++17 critic-lacunarity-check.cpp -o check && ./check
#include <array>
#include <cstdlib>
#include <cstdint>
#include <cstring>
#include <iostream>
#include <string>
#include <vector>
using namespace std;
const vector<string> bases={"01210212021012021201210","012102120210201021201210","0121021202102012021201210","01210212021020121021201210","0121021201210","012102010212021012021201210","0121020102120210121021201210","01210201021201210212010201210","012102010212012102012021201210","0121021201020120210201021201210","01210212021020102101201021201210","012102010212021012102012021201210","0121020102120121020120212010201210","01210201021201210212021012021201210"};
array<vector<string>,3> images;
array<uint64_t,6> counts{};
string source, image;
bool suffix_ok(const string& s){
    const int n=s.size();
    for(int d=1;2*d<=n;d++)if(s[n-1]==s[n-1-d] && s[n-2*d]==s[n-d] && memcmp(s.data()+n-2*d,s.data()+n-d,d)==0)return false;
    return true;
}
void go(){
    int depth=source.size();
    if(depth==5)return;
    for(int a=0;a<3;a++){
        if(depth==0 && a!=0)continue;
        source.push_back('0'+a);
        if(suffix_ok(source))for(const string& b:images[a]){
            auto old=image.size();
            for(char c:b){image.push_back(c);if(!suffix_ok(image)){cerr<<"FAIL "<<source<<" "<<image<<'\n';exit(1);}}
            ++counts[depth+1];go();image.resize(old);
        }
        source.pop_back();
    }
}
int main(){
    for(auto b:bases)for(int a=0;a<3;a++){
        auto x=b;for(char&c:x)c='0'+(c-'0'+a)%3;images[a].push_back(x);
    }
    go();for(int i=1;i<=5;i++)cout<<i<<" "<<counts[i]<<'\n';
    const string seed="012021201210201021012102012021012102120102012102120210";
    string proj;for(size_t i=1;i<seed.size();i+=3)proj+=seed[i];
    for(auto base:{seed,proj}){
        for(int a=0;a<3;a++)for(int b=0;b<3;b++)for(int c=0;c<3;c++)if(a!=b&&b!=c){
            string out;for(int z:{a,b,c})for(char t:base){out.push_back('0'+(t-'0'+z)%3);if(!suffix_ok(out)){cerr<<"seed failure\n";return 1;}}
        }
        cout<<"uniform seed length "<<base.size()<<" accepted\n";
    }
    for(const auto& a:bases)for(const auto& b:bases)
        if(a!=b && b.compare(0,a.size(),a)==0){cerr<<"prefix ambiguity\n";return 1;}
    cout<<"prefix-free family\n";
}
