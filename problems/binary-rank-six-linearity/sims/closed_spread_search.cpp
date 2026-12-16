#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <fstream>
#include <iostream>
#include <map>
#include <string>
#include <vector>
using namespace std;

int wedge(int a,int b) {
    int w=0,k=0;
    for(int i=0;i<6;++i)for(int j=i+1;j<6;++j,++k)
        w|=((((a>>i)&1)*((b>>j)&1))^(((a>>j)&1)*((b>>i)&1)))<<k;
    return w;
}
array<uint64_t,32768> lineMask{};
array<array<int,3>,32768> linePoints{};
array<vector<int>,64> through;
array<uint16_t,32768> spanElements{};
vector<int> chosen;
array<unsigned long long,16> nodes{},completions{};
unsigned long long branches=0,conflicts=0,calls=0;
unsigned long long coreWitnesses=0;
bool expired=false;
chrono::steady_clock::time_point started;
double secondsLimit=50;
ofstream out;
const uint64_t fullMask=(uint64_t(1)<<63)-1;

void search(int len,uint64_t covered) {
    int rank=__builtin_ctz(unsigned(len));++nodes[rank];
    if((++calls&4095)==0 && chrono::duration<double>(chrono::steady_clock::now()-started).count()>secondsLimit){expired=true;return;}
    if(covered==fullMask) {
        ++completions[rank];
        vector<int> lines;
        for(int i=1;i<len;++i)if(lineMask[spanElements[i]])lines.push_back(spanElements[i]);
        assert(lines.size()==21);
        array<int,4> coreBasis{};
        bool found=false;
        for(size_t i=0;i<lines.size()&&!found;++i)for(size_t j=i+1;j<lines.size()&&!found;++j) {
            auto first=linePoints[lines[i]],second=linePoints[lines[j]];
            array<int,4> test={first[0],first[1],second[0],second[1]};
            uint64_t core=0;
            for(int bits=1;bits<16;++bits) {
                int v=0;
                for(int k=0;k<4;++k)if((bits>>k)&1)v^=test[k];
                assert(v);core|=uint64_t(1)<<(v-1);
            }
            assert(__builtin_popcountll(core)==15);
            int contained=0;
            for(int w:lines)if((lineMask[w]&core)==lineMask[w])++contained;
            if(contained==5){coreBasis=test;found=true;}
        }
        if(!found){cerr<<"FAIL: complete closed spread has no five-line core\n";exit(3);}
        ++coreWitnesses;
        out<<"solution rank "<<rank<<" generators";for(int w:chosen)out<<' '<<w;
        out<<" core";for(int v:coreBasis)out<<' '<<v;
        out<<" lines";for(int w:lines)out<<' '<<w;
        out<<'\n';return;
    }
    int point=__builtin_ctzll(fullMask^covered)+1;
    for(int w:through[point]) {
        if(lineMask[w]&covered)continue;
        ++branches;
        uint64_t updated=covered;
        bool conflict=false;
        for(int i=0;i<len;++i) {
            int v=spanElements[i]^w;
            spanElements[len+i]=v;
            uint64_t mask=lineMask[v];
            if(mask&updated){conflict=true;break;}
            updated|=mask;
        }
        if(conflict){++conflicts;continue;}
        chosen.push_back(w);search(2*len,updated);chosen.pop_back();
        if(expired)return;
    }
}

int main(int argc,char**argv) {
    assert(argc>=2);out.open(argv[1]);assert(out);
    if(argc>2)secondsLimit=stod(argv[2]);
    int numberLines=0;
    for(int a=1;a<64;++a)for(int b=a+1;b<64;++b)if(b<(a^b)) {
        int c=a^b,w=wedge(a,b);assert(lineMask[w]==0);
        lineMask[w]=(uint64_t(1)<<(a-1))|(uint64_t(1)<<(b-1))|(uint64_t(1)<<(c-1));
        linePoints[w]={a,b,c};
        for(int p:{a,b,c})through[p].push_back(w);
        ++numberLines;
    }
    assert(numberLines==651);for(int p=1;p<64;++p)assert(through[p].size()==31);
    int len=1;uint64_t covered=0;
    for(auto [a,b]:{pair{1,2},pair{4,8},pair{16,32}}) {
        int w=wedge(a,b);chosen.push_back(w);
        for(int i=0;i<len;++i)spanElements[len+i]=spanElements[i]^w;
        len*=2;covered|=lineMask[w];
    }
    for(int i=0;i<len;++i)assert((lineMask[spanElements[i]]&covered)==lineMask[spanElements[i]]);
    started=chrono::steady_clock::now();search(len,covered);
    double elapsed=chrono::duration<double>(chrono::steady_clock::now()-started).count();
    cout<<"complete="<<!expired<<" seconds="<<elapsed<<" branches="<<branches<<" conflicts="<<conflicts<<'\n';
    cout<<"nodes";for(int r=0;r<=15;++r)if(nodes[r])cout<<' '<<r<<':'<<nodes[r];cout<<'\n';
    cout<<"solutions";for(int r=0;r<=15;++r)if(completions[r])cout<<' '<<r<<':'<<completions[r];cout<<'\n';
    cout<<"core_witnesses="<<coreWitnesses<<'\n';
    if(expired){cout<<"INCOMPLETE: time budget reached; no theorem certificate\n";return 2;}
    cout<<"PASS: exhaustive closure search completed and every leaf has a five-line core\n";
    return 0;
}
