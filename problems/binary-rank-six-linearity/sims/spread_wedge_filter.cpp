#include <array>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <map>
#include <set>
#include <sstream>
#include <string>
#include <vector>
using namespace std;

int wedge(int a,int b) {
    int w=0,k=0;
    for(int i=0;i<6;++i)for(int j=i+1;j<6;++j,++k)
        w|=((((a>>i)&1)*((b>>j)&1))^(((a>>j)&1)*((b>>i)&1)))<<k;
    return w;
}
int reduce(int w,const array<int,15>& basis) {
    for(int k=14;k>=0;--k)if((w>>k)&1)w^=basis[k];
    return w;
}
int main(int argc,char**argv) {
    assert(argc==3);
    ifstream in(argv[1]);ofstream out(argv[2]);assert(in&&out);
    string line;
    vector<uint64_t> rows;
    vector<string> records;
    while(getline(in,line)) {
        if(line.size()>=65 && line[64]==' ' && line.substr(0,64).find_first_not_of("01")==string::npos) {
            uint64_t row=0;
            for(int j=0;j<64;++j)if(line[j]=='0')row|=uint64_t(1)<<j;
            rows.push_back(row);
        }
        if(line.rfind("r ",0)==0)records.push_back(line);
    }
    assert(rows.size()==63);assert(records.size()==131044);
    array<uint64_t,64> rb{};vector<uint64_t> selected;
    for(uint64_t row:rows) {
        uint64_t z=row;
        for(int k=63;k>=0;--k)if((z>>k)&1) {
            if(rb[k])z^=rb[k];
            else {rb[k]=z;selected.push_back(row);break;}
        }
    }
    assert(selected.size()==6);
    map<uint64_t,int> coordinateMap;
    for(int v=0;v<64;++v) {
        uint64_t row=0;
        for(int i=0;i<6;++i)if((v>>i)&1)row^=selected[i];
        coordinateMap[row]=v;
    }
    assert(coordinateMap.size()==64);
    array<int,64> coordinate{};set<int> distinct;
    for(int p=1;p<=63;++p) {
        assert(coordinateMap.count(rows[p-1]));
        coordinate[p]=coordinateMap.at(rows[p-1]);
        distinct.insert(coordinate[p]);
    }
    assert(distinct.size()==63&&*distinct.begin()==1&&*distinct.rbegin()==63);
    vector<int> allLines;
    for(int a=1;a<64;++a)for(int b=a+1;b<64;++b)if(b<(a^b))allLines.push_back(wedge(a,b));
    assert(allLines.size()==651);assert(set<int>(allLines.begin(),allLines.end()).size()==651);
    map<int,int> rankHistogram, survivorsHistogram;
    int survivors=0;
    for(size_t record=0;record<records.size();++record) {
        istringstream ss(records[record]);string marker;ss>>marker;
        array<int,6> metadata{};for(int&v:metadata)ss>>v;
        array<int,63> points{};for(int&v:points){ss>>v;assert(1<=v&&v<=63);}
        assert(set<int>(points.begin(),points.end()).size()==63);
        array<int,15> basis{};set<int> spread;int rank=0;
        for(int k=0;k<21;++k) {
            int a=coordinate[points[3*k]],b=coordinate[points[3*k+1]],c=coordinate[points[3*k+2]];
            assert((a^b^c)==0);
            int w=wedge(a,b);spread.insert(w);
            w=reduce(w,basis);
            if(w){int pivot=31-__builtin_clz(unsigned(w));basis[pivot]=w;++rank;}
        }
        assert(spread.size()==21);++rankHistogram[rank];
        bool extra=false;
        for(int w:allLines)if(!spread.count(w)&&reduce(w,basis)==0){extra=true;break;}
        if(!extra) {
            ++survivors;++survivorsHistogram[rank];
            out<<"record "<<record+1<<" wedge_rank "<<rank<<" source "<<records[record]<<'\n';
            out<<"coordinates";for(int v:points)out<<' '<<coordinate[v];out<<'\n';
            out<<"basis";for(int v:basis)if(v)out<<' '<<v;out<<'\n';
        }
    }
    cout<<"records="<<records.size()<<" geometry_rows="<<rows.size()<<" geometry_rank="<<selected.size()<<" binary_lines="<<allLines.size()<<'\n';
    cout<<"wedge_rank_histogram";for(auto [r,c]:rankHistogram)cout<<' '<<r<<':'<<c;cout<<'\n';
    cout<<"closure_survivors="<<survivors<<" by_rank";for(auto [r,c]:survivorsHistogram)cout<<' '<<r<<':'<<c;cout<<'\n';
}
