#include <iostream>
#include <fstream>
#include <filesystem>
#include <vector>
#include <iomanip>
#include <sstream>
#include <stdexcept>
using namespace std;
// Split binary LRAT on action boundaries, without modifying any bytes.
int main(int argc,char**argv){
 if(argc!=4)throw runtime_error("usage: binary.lrat output_dir target_bytes");
 ifstream in(argv[1],ios::binary);if(!in)throw runtime_error("input");
 filesystem::create_directories(argv[2]);size_t lim=stoull(argv[3]),n=0,k=0;vector<char> buf;buf.reserve(lim+100000);
 auto get=[&](){int c=in.get();if(c<0)throw runtime_error("truncated action");buf.push_back(char(c));return c;};
 auto vi=[&](){int c=get();if(c==0)throw runtime_error("zero varint");while(c&128)c=get();if(!c)throw runtime_error("noncanonical varint");};
 auto seq=[&](){while(in.peek()!=0)vi();get();};
 auto flush=[&](){if(buf.empty())return;ostringstream name;name<<argv[2]<<"/"<<setw(6)<<setfill('0')<<k++<<".lrat";ofstream out(name.str(),ios::binary);out.write(buf.data(),buf.size());if(!out)throw runtime_error("write");buf.clear();};
 while(in.peek()!=EOF){int c=get();if(c=='a'){vi();seq();seq();}else if(c=='d'){seq();}else throw runtime_error("bad action");n++;if(buf.size()>=lim)flush();}flush();cout<<n<<" actions in "<<k<<" chunks\n";
}
