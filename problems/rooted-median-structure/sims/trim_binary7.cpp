// Untrusted backward dependency trim of CaDiCaL binary LRAT.
// Output must be independently checked against the unchanged CNF.
#include <algorithm>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <vector>
using namespace std;
static int dec(istream& f){uint64_t u=0;unsigned sh=0;for(;;){int b=f.get();if(b<0||sh>35)throw runtime_error("invalid varint");u|=uint64_t(b&127)<<sh;if(!(b&128))break;sh+=7;}if(u>uint64_t(2)*INT32_MAX+1)throw runtime_error("integer range");return u&1?-int(u>>1):int(u>>1);}
static void enc(ostream& o,int64_t x){uint64_t n=x<0?2*uint64_t(-x)+1:2*uint64_t(x);while(n>=128){o.put(char((n&127)|128));n>>=7;}o.put(char(n));}
static vector<int> seq(istream& f){vector<int> v;for(int x;(x=dec(f));)v.push_back(x);return v;}
int main(int argc,char**argv){if(argc!=4){cerr<<"usage input output initial-clause-count\n";return 2;}int base=stoi(argv[3]),maxid=base,empty=0;ifstream f(argv[1],ios::binary);vector<streamoff> off(base+1,-1);
 for(;;){auto at=f.tellg();int c=f.get();if(c==EOF)break;if(c=='d'){seq(f);continue;}if(c!='a')throw runtime_error("unknown action");int id=dec(f);if(id!=maxid+1)throw runtime_error("noncontiguous additions");maxid=id;off.push_back(at);auto lits=seq(f);seq(f);if(lits.empty()){empty=id;break;}}
 if(!empty)throw runtime_error("no empty clause");vector<uint8_t> used(maxid+1);used[empty]=1;size_t keep=0;f.clear();for(int id=empty;id>base;--id)if(used[id]){++keep;f.seekg(off[id]);if(f.get()!='a'||dec(f)!=id)throw runtime_error("bad offset");seq(f);for(int q:seq(f)){q=abs(q);if(q>=id)throw runtime_error("forward reference");if(q>base)used[q]=1;}}
 vector<int> mp(maxid+1);for(int i=1;i<=base;++i)mp[i]=i;int cur=base;for(int id=base+1;id<=empty;++id)if(used[id])mp[id]=++cur;
 f.clear();f.seekg(0);ofstream out(argv[2],ios::binary);for(;;){int c=f.get();if(c==EOF)break;if(c=='d'){bool start=false;for(int q:seq(f)){if(q<0||q>maxid)throw runtime_error("bad delete");if(!mp[q])continue;if(!start){out.put('d');start=true;}enc(out,mp[q]);}if(start)enc(out,0);continue;}if(c!='a')throw runtime_error("unknown action");int id=dec(f);auto lits=seq(f),hints=seq(f);if(id>empty)break;if(!used[id])continue;out.put('a');enc(out,mp[id]);for(int q:lits)enc(out,q);enc(out,0);for(int q:hints){int z=abs(q);if(z>maxid||!mp[z])throw runtime_error("lost hint");enc(out,q<0?-mp[z]:mp[z]);}enc(out,0);if(id==empty)break;}
 cerr<<"kept "<<keep<<" / "<<(empty-base)<<" additions\n";
}
